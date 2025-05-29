class ContestCreatorService
  attr_reader :contest

  def initialize(size:, subjects:, user_id:)
    @size = size
    @subjects = subjects
    @user_id = user_id
    @number_of_questions = get_number_of_questions_from_size(size)
  end

  def call
    @questions_per_subject = @number_of_questions / @subjects.count
    @order = 1

    ActiveRecord::Base.transaction do
      @contest = Contest.create!(user_id: @user_id)
      
      @subjects.each do |subject|
        picked_questions = QuestionPicker.new(subject: subject).pick(@questions_per_subject)
        
        picked_questions.each do |question|
          ContestQuestion.create!(contest: @contest, question: question, order: @order)
          @order += 1
          @number_of_questions -= 1
        end
        
        break if @number_of_questions <= 0
      end
      
      ContestAttempt.create!(user_id: @user_id, contest_id: @contest.id)

    end

    @contest
  end

  private

  def get_number_of_questions_from_size(size)
    case size
    when "medium" then 60
    when "small" then 30
    when "large" then 90
    else
      raise StandardError.new("Invalid size")
    end
  end
end
