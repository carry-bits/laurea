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

  test "should favorite a question" do
    assert_difference "@user.favorite_questions.count", 1 do
      @user.favorite_question(@question)
    end
    assert @user.favorited?(@question)
  end

  test "should unfavorite a question" do
    @user.favorite_question(@question)
    assert_difference "@user.favorite_questions.count", -1 do
      @user.unfavorite_question(@question)
    end
    assert_not @user.favorited?(@question)
  end

  test "should not favorite the same question twice" do
    @user.favorite_question(@question)
    assert_no_difference "@user.favorite_questions.count" do
      @user.favorite_question(@question)
    end
  end
end
