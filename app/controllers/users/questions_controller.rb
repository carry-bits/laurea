module Users
  class QuestionsController < ApplicationController
    before_action :set_question, only: %i[show]

    # def index
    #   @pagy, @questions = pagy(Question.joins(:rich_text_content).distinct
    #                                    .select(:id, :title, :total_attempts, :correct_attempts)
    #                                    .select_status(current_user.id)
    #                                    .search_by(filter_params[:query])
    #                                    .filter_by_year(filter_params[:year])
    #                                    .filter_by_exam(filter_params[:exam])
    #                                    .filter_by_subject(filter_params[:subject])
    #                                    .filter_by_status(current_user.id, filter_params[:status])
    #                                    .joins("INNER JOIN tags year_tags ON year_tags.taggable_id = questions.id AND year_tags.taggable_type = 'Question' AND year_tags.key = 'year'")
    #                                    .joins("INNER JOIN tags exam_tags ON exam_tags.taggable_id = questions.id AND exam_tags.taggable_type = 'Question' AND exam_tags.key = 'exam'")
    #                                    .order("year_tags.value DESC")
    #                                    .order("exam_tags.value ASC")
    #                                    .order(:title),
    #                                    page: params[:page])

    #   @exam_tag_values = Tag.where(key: "exam").select(:value).distinct
    #   @year_tag_values = Tag.where(key: "year").select(:value).order(value: :desc).distinct
    #   @subject_tag_values = Tag.where(key: "subject").select(:value).distinct
    # end

    def index
      allowed_columns = %w[title total_attempts correct_attempts]
      order = allowed_columns.include?(params[:order]) ? params[:order] : "title"
      direction = %w[asc desc].include?(params[:direction]) ? params[:direction] : "asc"
      @pagy, @questions = pagy(
        Question.joins(:rich_text_content).distinct
                .select(:id, :title, :total_attempts, :correct_attempts)
                .select_status(current_user.id)
                .search_by(filter_params[:query])
                .filter_by_year(filter_params[:year])
                .filter_by_exam(filter_params[:exam])
                .filter_by_subject(filter_params[:subject])
                .filter_by_status(current_user.id, filter_params[:status])
                .joins("INNER JOIN tags year_tags ON year_tags.taggable_id = questions.id AND year_tags.taggable_type = 'Question' AND year_tags.key = 'year'")
                .joins("INNER JOIN tags exam_tags ON exam_tags.taggable_id = questions.id AND exam_tags.taggable_type = 'Question' AND exam_tags.key = 'exam'")
                .order("year_tags.value DESC")
                .order("exam_tags.value ASC")
                .order(Arel.sql("#{order} #{direction}")),
        page: params[:page]
      )
      # Ordenamos manualmente por acceptance_rate, caso seja solicitado
      if params[:order] == "acceptance_rate"
        @questions = @questions.sort_by(&:acceptance_rate)
        @questions.reverse! if params[:direction] == "desc"
      end

      @exam_tag_values = Tag.where(key: "exam").select(:value).distinct
      @year_tag_values = Tag.where(key: "year").select(:value).order(value: :desc).distinct
      @subject_tag_values = Tag.where(key: "subject").select(:value).distinct
    end

    def show
      if params[:submission_id]
        @submission = @question.submissions.find(params[:submission_id])
        @selected_choice_identifier = Choice.find(@submission.choice_ids.first).identifier
        @correct_choice_identifier = @question.choices.find_by(score: 1).identifier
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
