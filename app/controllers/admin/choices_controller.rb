module Admin
  class ChoicesController < ApplicationController
    before_action :set_choice, only: %i[show edit update]
    before_action :set_question, only: %i[index new create edit destroy]

    def index
      @choices = @question.choices.order(:identifier)
    end

    def show; end

    def new
      @choice = Choice.new
    end

    def create
      @choice = @question.choices.new(choice_params)

      respond_to do |format|
        if @choice.save
          format.turbo_stream
          format.html { redirect_to admin_question_path(@question) }
        else
          format.html { render :new, status: :unprocessable_entity }
        end
      end
    end

    def edit
      @choices = @question.choices.order(:identifier)
    end

    def update
      if @choice.update(choice_params)
        respond_to do |format|
          format.turbo_stream { render turbo_stream: turbo_stream.update(@choice) }
        end
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @choice = @question.choices.find(params[:id])
      @choice.destroy

      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to admin_question_path(@question), status: :see_other }
      end
    end

    private

    def set_question
      @question = Question.find(params[:question_id])
    end

    def set_choice
      @choice = Choice.find(params[:id])
    end

    def choice_params
      params.require(:choice).permit(:content, :score, :identifier)
    end
  end
end
