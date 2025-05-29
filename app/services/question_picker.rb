class QuestionPicker
  def initialize(subject:)
    @subject = subject
  end

  def pick(limit)
    scope = Question.joins(:tags).where(tags: { key: "subject", value: @subject }).distinct
    total = scope.count

    return [] if total == 0

    max_offset = [total - limit, 0].max
    offset = rand(max_offset + 1)

    scope.offset(offset).limit(limit)
  end
end
