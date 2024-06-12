module Users
  class QuestionsController < ApplicationController
    before_action :set_question, only: %i[show]

    def index
      @pagy, @questions = pagy(Question.joins(:rich_text_content).distinct
                                       .search_by(filter_params[:query])
                                       .filter_by_year(filter_params[:year])
                                       .filter_by_exam(filter_params[:exam])
                                       .filter_by_subject(filter_params[:subject])
                                       .filter_by_user_submission(current_user.id, filter_params[:status]),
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
      @question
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
