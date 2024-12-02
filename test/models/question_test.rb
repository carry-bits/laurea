require "test_helper"
require "minitest/autorun"
require "minitest/mock"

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

    create(:submission, user: @user1, question: @question, choices: [ @correct_choice ], started_at: Time.current.to_s)
    create(:submission, user: @user2, question: @question, choices: [ @correct_choice ], started_at: Time.current.to_s)

    assert_equal 100, @question.acceptance_rate
  end

  test "acceptance rate for question with all incorrect submission is zero" do
    @incorrect_choice = create(:choice, question: @question, score: 0)

    create(:submission, user: @user1, question: @question, choices: [ @incorrect_choice ], started_at: Time.current.to_s)
    create(:submission, user: @user2, question: @question, choices: [ @incorrect_choice ], started_at: Time.current.to_s)

    assert_equal 0, @question.acceptance_rate
  end

  test "acceptance rate for question with mixed correct and incorrect submissions" do
    @user3 = create(:user)
    @user4 = create(:user)
    @user5 = create(:user)
    @user6 = create(:user)
    @correct_choice = create(:correct_choice, question: @question)
    @incorrect_choice = create(:choice, question: @question, score: 0)

    create(:submission, user: @user1, question: @question, choices: [ @correct_choice ], started_at: Time.current.to_s)
    create(:submission, user: @user2, question: @question, choices: [ @incorrect_choice ], started_at: Time.current.to_s)
    create(:submission, user: @user3, question: @question, choices: [ @incorrect_choice ], started_at: Time.current.to_s)
    create(:submission, user: @user4, question: @question, choices: [ @correct_choice ], started_at: Time.current.to_s)
    create(:submission, user: @user5, question: @question, choices: [ @incorrect_choice ], started_at: Time.current.to_s)
    create(:submission, user: @user6, question: @question, choices: [ @incorrect_choice ], started_at: Time.current.to_s)

    assert_equal 33.3, @question.acceptance_rate.round(1)
  end

  test "acceptance rate with multiple submissions from same user count only first submission" do
    @correct_choice = create(:correct_choice, question: @question)
    @incorrect_choice = create(:choice, question: @question, score: 0)

    create(:submission, user: @user1, question: @question, choices: [ @incorrect_choice ], started_at: Time.current.to_s)
    create(:submission, user: @user1, question: @question, choices: [ @correct_choice ], started_at: Time.current.to_s)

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
    create(:submission, user: @user1, question: @question, choices: [ @incorrect_choice, @correct_choice ], started_at: Time.current.to_s)
    create(:submission, user: @user2, question: @question, choices: [ @incorrect_choice ], started_at: Time.current.to_s)

    @question.update_attempts

    assert_equal 2, @question.total_attempts
    assert_equal 1, @question.correct_attempts
  end

  test "multiple submissions from the same user only count once" do
    @correct_choice = create(:correct_choice, question: @question)
    @incorrect_choice = create(:choice, question: @question)
    create(:submission, user: @user1, question: @question, choices: [ @correct_choice ], started_at: Time.current.to_s)
    create(:submission, user: @user1, question: @question, choices: [ @incorrect_choice ], started_at: Time.current.to_s)

    @question.update_attempts

    assert_equal 1, @question.total_attempts
    assert_equal 1, @question.correct_attempts
  end

  test "submission is not created if question update fails" do
    @correct_choice = create(:correct_choice, question: @question)

    @question.stub(:update_attempts, -> { raise ActiveRecord::RecordInvalid.new(@question) }) do
      assert_no_difference "Submission.count" do
        assert_raises(ActiveRecord::RecordInvalid) do
          Submission.create!(user: @user1, question: @question, choices: [ @correct_choice ], started_at: Time.current.to_s)
        end
      end
    end

    assert_equal 0, @question.total_attempts
    assert_equal 0, @question.correct_attempts
  end
end
