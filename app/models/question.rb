class Question < ApplicationRecord
  validates :content, :title, presence: true

  has_rich_text :content

  has_many :tags, as: :taggable, dependent: :destroy
  has_many :choices, dependent: :destroy
  has_many :submissions, dependent: :destroy
  has_many :solutions, dependent: :destroy
  has_many :favorites, as: :favoritable, dependent: :destroy

  scope :search_by, ->(query) { where("action_text_rich_texts.body LIKE :query OR questions.title LIKE :query", query: "%#{query}%") if query.present? }
  scope :filter_by_exam, ->(exam) { joins("INNER JOIN tags exam_tags ON exam_tags.taggable_id = questions.id AND exam_tags.taggable_type = 'Question' AND exam_tags.key = 'exam'")
                                     .where("exam_tags.key = 'exam' AND exam_tags.value = ?", exam) if exam.present? }
  scope :filter_by_subject, ->(subject) { joins("INNER JOIN tags subject_tags ON subject_tags.taggable_id = questions.id AND subject_tags.taggable_type = 'Question'")
                                           .where("subject_tags.key = 'subject' AND subject_tags.value = ?", subject) if subject.present? }
  scope :filter_by_year, ->(year) { joins("INNER JOIN tags year_tags ON year_tags.taggable_id = questions.id AND year_tags.taggable_type = 'Question' AND year_tags.key = 'year'")
                                     .where("year_tags.key = 'year' AND year_tags.value = ?", year) if year.present? }
  scope :filter_by_status, ->(user_id, status) {
    case status
    when "solved"
      solved_by(user_id)
    when "attempted"
      attempted_by(user_id)
    when "not_submitted"
      not_submitted_by(user_id)
    when "unsolved"
      unsolved_by(user_id)
    when "all"
      all
    end
  }
<<<<<<< HEAD
  scope :attempted_by, ->(user_id) { left_outer_joins(submissions: :choices).where(submissions: { user_id: user_id }).where(choices: { score: 0 })
                                      .where.not(id: solved_by(user_id).ids) }
  scope :solved_by, ->(user_id) { joins(submissions: :choices).where(submissions: { user_id: user_id }).where(choices: { score: 1 }) }
  scope :not_submited_by, ->(user_id) { left_outer_joins(:submissions)
=======
  scope :attempted_by, -> (user_id) { joins(submissions: :choices).where(submissions: { user_id: user_id }).distinct }
  scope :solved_by, -> (user_id) { joins(submissions: :choices).where(submissions: { user_id: user_id }).where(choices: { score: 1 }).distinct }
  scope :unsolved_by, -> (user_id) { joins(submissions: :choices).where(submissions: { user_id: user_id }).where(choices: { score: 0 }).where.not(id: solved_by(user_id).ids).distinct }
  scope :not_submitted_by, -> (user_id) { left_outer_joins(:submissions)
>>>>>>> be4103789fc258fb1a09f2e4b15deed963a39d7b
                                         .where("submissions.user_id IS NULL OR submissions.user_id != ?", user_id)
                                         .where.not(id: Submission.select(:question_id).where(user_id: user_id)) }

  def self.select_status(user_id)
    select(<<-SQL)
            questions.id,
            questions.title,
            CASE
              WHEN MAX(choices.score) = 1 THEN 'solved'
              WHEN MAX(choices.score) = 0 THEN 'attempted'
              ELSE 'to_do'
            END AS status
            SQL
            .joins(<<-SQL)
              LEFT JOIN submissions ON questions.id = submissions.question_id AND submissions.user_id = #{sanitize_sql(user_id)}
              LEFT JOIN choices_submissions ON submissions.id = choices_submissions.submission_id
              LEFT JOIN choices ON choices_submissions.choice_id = choices.id
            SQL
            .group("questions.id, questions.title")
  end
end
