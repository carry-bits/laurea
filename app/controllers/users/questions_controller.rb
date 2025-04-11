module Users
  class QuestionsController < ApplicationController
    before_action :set_question, only: %i[show]

    def index
      1 / 0
      sortable_columns = %w[question_id title total_attempts correct_attempts acceptance_rate created_at]
      sort_order = sortable_columns.include?(params[:order]) ? params[:order] : "year_tags.value"
      sort_direction = %w[asc desc].include?(params[:direction]) ? params[:direction] : "desc"

      base_query = Question.joins(:rich_text_content).distinct
              .select("questions.id AS question_id, questions.title, questions.total_attempts, questions.correct_attempts")
              .select("CASE
                        WHEN questions.total_attempts = 0 THEN 0
                        ELSE (questions.correct_attempts * 100.0 / questions.total_attempts)
                      END AS acceptance_rate")
              .select_status(current_user.id)
              .search_by(filter_params[:query])
              .filter_by_year(filter_params[:year])
              .filter_by_exam(filter_params[:exam])
              .filter_by_subject(filter_params[:subject])
              .filter_by_status(current_user.id, filter_params[:status])
              .joins("INNER JOIN tags year_tags ON year_tags.taggable_id = questions.id AND year_tags.taggable_type = 'Question' AND year_tags.key = 'year'")
              .joins("INNER JOIN tags exam_tags ON exam_tags.taggable_id = questions.id AND exam_tags.taggable_type = 'Question' AND exam_tags.key = 'exam'")

      order_expression = if sort_order == "acceptance_rate"
        "CASE
          WHEN questions.total_attempts = 0 THEN 0
          ELSE (questions.correct_attempts * 100.0 / questions.total_attempts)
        END #{sort_direction}"
      else
        "#{sort_order} #{sort_direction}"
      end

      @pagy, @questions = pagy(
        base_query.order(Arel.sql(order_expression)),
        page: params[:page]
      )

      @exam_tag_values = Tag.where(key: "exam").select(:value).distinct
      @year_tag_values = Tag.where(key: "year").select(:value).order(value: :desc).distinct
      @subject_tag_values = Tag.where(key: "subject").select(:value).distinct
    end

    def show
      @accessed_at = Time.current
      if params[:submission_id]
        @submission = @question.submissions.find(params[:submission_id])
        @selected_choice_identifier = Choice.find(@submission.choice_ids.first).identifier
        @correct_choice_identifier = @question.choices.find_by(score: 1).identifier
      end

      if session[:achievement_ids].present?
        @new_achievements = Achievement.where(id: session.delete(:achievement_ids))
      end
    end

    def summary
      art_questions = Question.joins(:tags).where(tags: { key: "subject", value: "art" })
      solved_art_questions_count = Question.joins(:submissions)
                                      .joins("JOIN choices_submissions ON choices_submissions.submission_id = submissions.id")
                                      .joins("JOIN choices ON choices.id = choices_submissions.choice_id AND choices.score = 1")
                                      .where(submissions: { user_id: current_user.id })
                                      .where(id: art_questions.ids)
                                      .distinct
                                      .count

      biology_questions = Question.joins(:tags).where(tags: { key: "subject", value: "biology" })
      solved_biology_questions_count = Question.joins(:submissions)
                                      .joins("JOIN choices_submissions ON choices_submissions.submission_id = submissions.id")
                                      .joins("JOIN choices ON choices.id = choices_submissions.choice_id AND choices.score = 1")
                                      .where(submissions: { user_id: current_user.id })
                                      .where(id: biology_questions.ids)
                                      .distinct
                                      .count

      spanish_questions = Question.joins(:tags).where(tags: { key: "subject", value: "spanish" })
      solved_spanish_questions_count = Question.joins(:submissions)
                                      .joins("JOIN choices_submissions ON choices_submissions.submission_id = submissions.id")
                                      .joins("JOIN choices ON choices.id = choices_submissions.choice_id AND choices.score = 1")
                                      .where(submissions: { user_id: current_user.id })
                                      .where(id: spanish_questions.ids)
                                      .distinct
                                      .count

      physics_questions = Question.joins(:tags).where(tags: { key: "subject", value: "physics" })
      solved_physics_questions_count = Question.joins(:submissions)
                                      .joins("JOIN choices_submissions ON choices_submissions.submission_id = submissions.id")
                                      .joins("JOIN choices ON choices.id = choices_submissions.choice_id AND choices.score = 1")
                                      .where(submissions: { user_id: current_user.id })
                                      .where(id: physics_questions.ids)
                                      .distinct
                                      .count

      philosophy_questions = Question.joins(:tags).where(tags: { key: "subject", value: "philosophy" })
      solved_philosophy_questions_count = Question.joins(:submissions)
                                      .joins("JOIN choices_submissions ON choices_submissions.submission_id = submissions.id")
                                      .joins("JOIN choices ON choices.id = choices_submissions.choice_id AND choices.score = 1")
                                      .where(submissions: { user_id: current_user.id })
                                      .where(id: philosophy_questions.ids)
                                      .distinct
                                      .count

      geography_questions = Question.joins(:tags).where(tags: { key: "subject", value: "geography" })
      solved_geography_questions_count = Question.joins(:submissions)
                                      .joins("JOIN choices_submissions ON choices_submissions.submission_id = submissions.id")
                                      .joins("JOIN choices ON choices.id = choices_submissions.choice_id AND choices.score = 1")
                                      .where(submissions: { user_id: current_user.id })
                                      .where(id: geography_questions.ids)
                                      .distinct
                                      .count

      history_questions = Question.joins(:tags).where(tags: { key: "subject", value: "history" })
      solved_history_questions_count = Question.joins(:submissions)
                                      .joins("JOIN choices_submissions ON choices_submissions.submission_id = submissions.id")
                                      .joins("JOIN choices ON choices.id = choices_submissions.choice_id AND choices.score = 1")
                                      .where(submissions: { user_id: current_user.id })
                                      .where(id: history_questions.ids)
                                      .distinct
                                      .count

      english_questions = Question.joins(:tags).where(tags: { key: "subject", value: "english" })
      solved_english_questions_count = Question.joins(:submissions)
                                      .joins("JOIN choices_submissions ON choices_submissions.submission_id = submissions.id")
                                      .joins("JOIN choices ON choices.id = choices_submissions.choice_id AND choices.score = 1")
                                      .where(submissions: { user_id: current_user.id })
                                      .where(id: english_questions.ids)
                                      .distinct
                                      .count

      literature_questions = Question.joins(:tags).where(tags: { key: "subject", value: "literature" })
      solved_literature_questions_count = Question.joins(:submissions)
                                      .joins("JOIN choices_submissions ON choices_submissions.submission_id = submissions.id")
                                      .joins("JOIN choices ON choices.id = choices_submissions.choice_id AND choices.score = 1")
                                      .where(submissions: { user_id: current_user.id })
                                      .where(id: literature_questions.ids)
                                      .distinct
                                      .count

      math_questions = Question.joins(:tags).where(tags: { key: "subject", value: "math" })
      solved_math_questions_count = Question.joins(:submissions)
                                      .joins("JOIN choices_submissions ON choices_submissions.submission_id = submissions.id")
                                      .joins("JOIN choices ON choices.id = choices_submissions.choice_id AND choices.score = 1")
                                      .where(submissions: { user_id: current_user.id })
                                      .where(id: math_questions.ids)
                                      .distinct
                                      .count

      portuguese_questions = Question.joins(:tags).where(tags: { key: "subject", value: "portuguese" })
      solved_portuguese_questions_count = Question.joins(:submissions)
                                      .joins("JOIN choices_submissions ON choices_submissions.submission_id = submissions.id")
                                      .joins("JOIN choices ON choices.id = choices_submissions.choice_id AND choices.score = 1")
                                      .where(submissions: { user_id: current_user.id })
                                      .where(id: portuguese_questions.ids)
                                      .distinct
                                      .count

      chemistry_questions = Question.joins(:tags).where(tags: { key: "subject", value: "chemistry" })
      solved_chemistry_questions_count = Question.joins(:submissions)
                                      .joins("JOIN choices_submissions ON choices_submissions.submission_id = submissions.id")
                                      .joins("JOIN choices ON choices.id = choices_submissions.choice_id AND choices.score = 1")
                                      .where(submissions: { user_id: current_user.id })
                                      .where(id: chemistry_questions.ids)
                                      .distinct
                                      .count

      sociology_questions = Question.joins(:tags).where(tags: { key: "subject", value: "sociology" })
      solved_sociology_questions_count = Question.joins(:submissions)
                                      .joins("JOIN choices_submissions ON choices_submissions.submission_id = submissions.id")
                                      .joins("JOIN choices ON choices.id = choices_submissions.choice_id AND choices.score = 1")
                                      .where(submissions: { user_id: current_user.id })
                                      .where(id: sociology_questions.ids)
                                      .distinct
                                      .count

      @summary = {
        art: "#{solved_art_questions_count}/#{art_questions.count}",
        biology: "#{solved_biology_questions_count}/#{biology_questions.count}",
        spanish: "#{solved_spanish_questions_count}/#{spanish_questions.count}",
        physics: "#{solved_physics_questions_count}/#{physics_questions.count}",
        philosophy: "#{solved_philosophy_questions_count}/#{philosophy_questions.count}",
        geography: "#{solved_geography_questions_count}/#{geography_questions.count}",
        history: "#{solved_history_questions_count}/#{history_questions.count}",
        english: "#{solved_english_questions_count}/#{english_questions.count}",
        literature: "#{solved_literature_questions_count}/#{literature_questions.count}",
        math: "#{solved_math_questions_count}/#{math_questions.count}",
        portuguese: "#{solved_portuguese_questions_count}/#{portuguese_questions.count}",
        chemistry: "#{solved_chemistry_questions_count}/#{chemistry_questions.count}",
        sociology: "#{solved_sociology_questions_count}/#{sociology_questions.count}"
      }

      render "questions/summary"
    end

    private

    def set_question
      @question = Question.find(params[:id])
    end

    def filter_params
      params.permit(:query, :year, :exam, :subject, :status, :order, :direction)
    end
  end
end
