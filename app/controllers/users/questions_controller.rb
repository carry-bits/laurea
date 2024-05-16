module Users
  class QuestionsController < ApplicationController
    before_action :set_question, only: %i[show submit_answer]

    def index
      @questions = Question.all
    end

    def show
      @question
      @choice = Choice.new
    end

    def submit_answer
      @choice = Choice.find(params[:choice_id])
      @correct_answer = @choice.correct?
      render :show
    end

    private

    def set_question
      @question = Question.find(params[:id])
    end
  end
end
