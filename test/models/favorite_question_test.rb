require "test_helper"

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

  test "user favorite a question" do
    assert_difference "@user.favorite_questions.count", 1 do
      @user.favorite_question(@question)
    end

    assert @user.favorited?(@question)
    assert_includes @user.favorited_questions, @question
  end

  test "user unfavorite a question" do
    @user.favorite_question(@question)
    assert_difference "@user.favorite_questions.count", -1 do
      @user.unfavorite_question(@question)
    end

    assert_not @user.favorited?(@question)
    assert_not_includes @user.favorited_questions, @question
  end

  test "user cannot favorite the same question twice" do
    @user.favorite_question(@question)
    assert_no_difference "@user.favorite_questions.count" do
      @user.favorite_question(@question)
    end

    assert_equal 1, @user.favorite_questions.where(question: @question).count
  end

  test "user has a list of his favorited questions" do
    @question_two = Question.create!(title: "What is MVC?", content: "Explain the MVC design pattern.")

    @user.favorite_question(@question)
    @user.favorite_question(@question_two)

    favorited_questions = @user.favorited_questions

    assert_includes favorited_questions, @question
    assert_includes favorited_questions, @question_two
    assert_equal 2, favorited_questions.count
  end
end
