module Users
  class QuestionsController < ApplicationController
    before_action :set_question, only: %i[show]

    def index
      @questions = filter_questions(params)

      @exam_tag_values = Tag
      .where( key: 'exam')
      .select(:value)
      .distinct

      @year_tag_values = Tag
      .where( key: 'year')
      .select(:value)
      .distinct
    end

    def show
      if params[:submission_id]
        @submission = Submission.find(params[:submission_id])
        @selected = Choice.find(@submission.choice_ids.first).identifier
        @correct = @question.choices.find_by(score: 1).identifier

      #   respond_to do |format|
      #     format.turbo_stream do
      #       render turbo_stream: turbo_stream.replace(
      #           "result",
      #           template: "/users/submissions/result",
      #           locals: {
      #             submission: submission,
      #             question: @question,
      #             selected: selected,
      #             correct: correct
      #           }
      #         )
      #     end
      #   end
      end
    end

    private

    def set_question
      @question = Question.find(params[:id])
    end

    def filter_questions(params)
      questions = Question.joins(:rich_text_content).distinct

      if params[:query].present?
        questions = questions.where("action_text_rich_texts.body LIKE :query OR questions.title LIKE :query", query: "%#{params[:query]}%")
      end

      if params[:exam].present? && params[:year].present?
        questions = questions
                     .joins("INNER JOIN tags exam_tags ON exam_tags.taggable_id = questions.id AND exam_tags.taggable_type = 'Question' AND exam_tags.key = 'exam'")
                     .joins("INNER JOIN tags year_tags ON year_tags.taggable_id = questions.id AND year_tags.taggable_type = 'Question' AND year_tags.key = 'year'")
                     .where("exam_tags.value = ? AND year_tags.value = ?", params[:exam], params[:year])
      elsif params[:exam].present?
        questions = questions
                     .joins("INNER JOIN tags exam_tags ON exam_tags.taggable_id = questions.id AND exam_tags.taggable_type = 'Question'")
                     .where("exam_tags.key = 'exam' AND exam_tags.value = ?", params[:exam])
      elsif params[:year].present?
        questions = questions
                     .joins("INNER JOIN tags year_tags ON year_tags.taggable_id = questions.id AND year_tags.taggable_type = 'Question'")
                     .where("year_tags.key = 'year' AND year_tags.value = ?", params[:year])
      end
      questions
    end
  end
end
