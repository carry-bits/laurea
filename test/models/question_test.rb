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
end
