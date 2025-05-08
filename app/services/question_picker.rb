class QuestionPicker
  def initialize(user_id:, subject:)
    @user_id = user_id
    @subject = subject
  end

  def pick(limit)
    Question.joins(:tags).where(tags: { key: "subject", value: @subject }).distinct.limit(limit)
  end
end
