module Users
  class QuestionsController < ApplicationController
    before_action :set_question, only: %i[show]

    def index
      if params[:query].present?
        @questions = Question.joins(:rich_text_content)
        .where("action_text_rich_texts.body LIKE ?", "%#{params[:query]}%")
        .or(Question.where("title LIKE ?", "%#{params[:query]}%"))
        # .or(Question.where(tags: { tag_keys: { key: 'year' }, tag_values: { value: params[:year] } }))
      else
        @questions = Question.all
      end
    end

    def show
      @question
    end

    private

    def set_question
      @question = Question.find(params[:id])
    end
  end
end
