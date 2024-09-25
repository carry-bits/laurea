require "test_helper"

class SubmissionTest < ActiveSupport::TestCase
  def setup
    @user = create(:user)
    @question = create(:question)
    @correct_choice = create(:correct_choice, question: @question)
    @incorrect_choice = create(:choice, question: @question)
  end

  test "submission should associate with choices" do
    submission = create(:submission, user: @user, question: @question, choices: [ @correct_choice, @incorrect_choice ])

    assert_equal 2, submission.choices.count
    assert submission.choices.include?(@correct_choice)
    assert submission.choices.include?(@incorrect_choice)
  end
end
