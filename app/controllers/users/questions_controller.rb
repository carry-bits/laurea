module Users
  class QuestionsController < ApplicationController
    before_action :set_question, only: %i[show]

    def index
      @questions = Question.all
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
