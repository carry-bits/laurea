module Admin
  class ChoicesController < ApplicationController
    before_action :set_choice, only: %i[show edit update]

    def index
      @choices = Choice.all
    end

    def show; end

    def new
      @choice = Choice.new
    end

    def create
      @question = Question.find(params[:question_id])
      @choice = @question.choices.create(choice_params)
      redirect_to admin_question_path(@question)
    end

    def edit; end

    def update
      if @choice.update(choice)
        redirect_to admin_question_path(@choice)
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @question = Question.find(params[:question_id])
      @choice = @question.choices.find(params[:id])
      @choice.destroy

      redirect_to admin_question_path(@question), status: :see_other
    end

    private

    def set_choice
      @choice = Choice.find(params[:id])
    end

    def choice_params
      params.require(:choice).permit(:content, :correct)
    end
  end
end
