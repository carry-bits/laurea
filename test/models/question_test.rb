require "test_helper"

class QuestionTest < ActiveSupport::TestCase
  def setup
    @user1 = create(:user)
    @user2 = create(:user)
    @question = create(:question)
  end
  test "acceptance rate for question with no submissions is zero" do
    assert_equal 0, @question.acceptance_rate
  end

  test "acceptance rate for question with all correct submissions is 100" do
    @correct_choice = create(:correct_choice, question: @question)

    create(:submission, user: @user1, question: @question, choices: [ @correct_choice ])
    create(:submission, user: @user2, question: @question, choices: [ @correct_choice ])

    assert_equal 100, @question.acceptance_rate
  end

  test "acceptance rate for question with all incorrect submission is zero" do
    @incorrect_choice = create(:choice, question: @question, score: 0)

    create(:submission, user: @user1, question: @question, choices: [ @incorrect_choice ])
    create(:submission, user: @user2, question: @question, choices: [ @incorrect_choice ])

    assert_equal 0, @question.acceptance_rate
  end

  test "acceptance rate for question with mixed correct and incorrect submissions" do
    @correct_choice = create(:correct_choice, question: @question)
    @incorrect_choice = create(:choice, question: @question, score: 0)

    create(:submission, user: @user1, question: @question, choices: [ @correct_choice ])
    create(:submission, user: @user2, question: @question, choices: [ @incorrect_choice ])

    assert_equal 50, @question.acceptance_rate
  end

  test "acceptance rate with multiple submissions from same user count only first submission" do
    @correct_choice = create(:correct_choice, question: @question)
    @incorrect_choice = create(:choice, question: @question, score: 0)

    create(:submission, user: @user1, question: @question, choices: [ @incorrect_choice ])
    create(:submission, user: @user1, question: @question, choices: [ @correct_choice ])

    assert_equal 0.0, @question.acceptance_rate
  end
  test "question with no submissions has zero attempts" do
    @question.update_attempts

    assert_equal 0, @question.total_attempts
    assert_equal 0, @question.correct_attempts
  end
  test "after create updates question attempts" do
    @correct_choice = create(:correct_choice, question: @question)
    @incorrect_choice = create(:choice, question: @question)
    create(:submission, user: @user1, question: @question, choices: [ @incorrect_choice, @correct_choice ])
    create(:submission, user: @user2, question: @question, choices: [ @incorrect_choice ])

    @question.update_attempts

    assert_equal 2, @question.total_attempts
    assert_equal 1, @question.correct_attempts
  end

  test "multiple submissions from the same user only count once" do
    @correct_choice = create(:correct_choice, question: @question)
    @incorrect_choice = create(:choice, question: @question)
    create(:submission, user: @user1, question: @question, choices: [ @correct_choice ])
    create(:submission, user: @user1, question: @question, choices: [ @incorrect_choice ])

    @question.update_attempts

    assert_equal 1, @question.total_attempts
    assert_equal 1, @question.correct_attempts
  end
end
