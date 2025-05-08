class ContestCreatorService
  attr_reader :contest

  def initialize(user_id, size, subjects)
    @user_id = user_id
    @size = size
    @subjects = subjects
    @number_of_questions = case @size
    when "medium" then 60
    when "small" then 30
    when "large" then 90
    else "undefined size"
    end
  end

  def call
    @questions_per_subject = @number_of_questions / @subjects.count
    @order = 1

    ActiveRecord::Base.transaction do
      @contest = Contest.create!

      @subjects.each do |subject|
        picked_questions = QuestionPicker.new(user_id: @user_id, subject: subject).pick(@questions_per_subject)

        picked_questions.each do |question|
          ContestQuestion.create!(contest: contest, question: question, order: @order)
          @order += 1
          @number_of_questions -= 1
          break if @number_of_questions <= 0
        end

        break if @number_of_questions <= 0
      end
    end
  end
end
