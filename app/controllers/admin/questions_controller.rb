module Admin
  class QuestionsController < ApplicationController
    before_action :set_question, only: %i[show edit update destroy]

    def index
      @questions = Question.all
    end

    def show
      @question
    end

    def new
      @question = Question.new
    end

    def create
      @question = Question.new(question_params)

      if @question.save
        redirect_to admin_question_path(@question)
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit
      @question
    end

    def update
      if @question.update(question_params)
        format.turbo_stream { render turbo_stream: turbo_stream.update("choices") }
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @question.destroy

      redirect_to new_admin_question_path
    end

    private

    def set_question
      @question = Question.find(params[:id])
    end

    def question_params
      params.require(:question).permit(:title, :content)
    end
  end
end
