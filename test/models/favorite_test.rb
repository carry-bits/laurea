require "test_helper"

class FavoriteQuestionTest < ActiveSupport::TestCase
  def setup
    @user = create(:user)
    @question = create(:question)
    @question_two = create(:question)
  end

  test "user favorites a question" do
    assert_difference "@user.favorites.count", 1 do
      @user.favorites.create(favoritable: @question)
    end
  end

  test "user unfavorites a question" do
    @user.favorites.create(favoritable: @question)
    assert_difference "@user.favorited_questions.count", -1 do
      @user.favorites.where(favoritable: @question).destroy_all
    end
    assert_not_includes @user.favorites, @question
  end

  test "user cannot favorite the same question twice" do
    @user.favorites.create(favoritable: @question)
    assert_no_difference "@user.favorites.count" do
      @user.favorites.create(favoritable: @question)
    end

    assert_equal 1, @user.favorites.where(id: @question.id).count
  end

  test "user has a list of their favorited questions" do
    @user.favorites.create(favoritable: @question)
    @user.favorites.create(favoritable: @question_two)

    favorited_questions = @user.favorited_questions

    assert_includes favorited_questions, @question
    assert_includes favorited_questions, @question_two
    assert_equal 2, favorited_questions.count
  end
end
