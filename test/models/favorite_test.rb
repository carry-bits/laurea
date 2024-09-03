require "test_helper"
require "minitest/autorun"
require "minitest/mock"

class FavoriteQuestionTest < ActiveSupport::TestCase
  def setup
    @stripe_customer_mock = Minitest::Mock.new
    @stripe_customer_mock.expect :id, "cus_123456789"

    Stripe::Customer.stub(:create, @stripe_customer_mock) do
      @user = User.create!(full_name: "Priscila Sabino", email: "priscila@example.com",
                           password: "ValidPassword1!", password_confirmation: "ValidPassword1!",
                           confirmed_at: Time.now)
    end

    @question = Question.create!(title: "Português - UFRJ",
                                 content: "Assinale a alternativa corretamente pontuada.")

    @question_two = Question.create!(title: "Biologia - ENEM",
                                     content: "Assinale a alternativa corretamente pontuada.")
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
