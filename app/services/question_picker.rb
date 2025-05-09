class QuestionPicker
  def initialize(subject:)
    @subject = subject
  end

  def pick(limit)
    Question.joins(:tags).where(tags: { key: "subject", value: @subject }).distinct.limit(limit)
  end
end
