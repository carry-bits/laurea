module Users
  class QuestionsController < ApplicationController
    before_action :set_question, only: %i[show]

    def index
      @pagy, @questions = pagy(Question.joins(:rich_text_content).distinct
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
                                       .order(:title),
                                       page: params[:page])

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
        @submission = @question.submissions.find(params[:submission_id])
        @selected = Choice.find(@submission.choice_ids.first).identifier
        @correct = @question.choices.find_by(score: 1).identifier
      end
    end

    private

    def set_question
      @question = Question.find(params[:id])
    end

    def filter_params
      params.permit(:query, :year, :exam, :subject, :status)
    end
  end
end
