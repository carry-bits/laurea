module Admin
  class TagsController < ApplicationController
    before_action :set_tag, only: %i[show edit update]

    def index
      @tags = Tag.all
    end

    def show; end

    def new
      @question = Question.find(params[:question_id])
      @tag = Tag.new
    end

    def create
      @question = Question.find(params[:question_id])
      @tag = @question.tags.new(tag_params)

      if @tag.save
        redirect_to admin_question_path(@question)
      else
        render :new, status: :unprocessable_entity
      end
    end

    def edit; end

    def update
      if @tag.update(tag)
        redirect_to admin_question_path(@tag)
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @question = Question.find(params[:question_id])
      @tag = @question.tags.find(params[:id])
      @tag.destroy

      redirect_to admin_question_path(@question), status: :see_other
    end

    private

    def set_tag
      @tag = Tag.find(params[:id])
    end

    def tag_params
      params.require(:tag).permit(:key, :value)
    end
  end
end
