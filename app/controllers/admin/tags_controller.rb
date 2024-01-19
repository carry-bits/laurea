module Admin
  class TagsController < ApplicationController
    before_action :set_tag, only: %i[show edit update destroy]

    def index
      @tags = Tag.all
    end

    def show
      @tag
    end

    def new
      @tag = Tag.new
    end

    def create
      @question = Question.find(params[:question_id])
      @tag = @question.tags.create(tag_params)
      redirect_to admin_question_path(@question)
    end

    def edit
      @tag
    end

    def update
      if @tag.update(tag)
        redirect_to admin_question_path(@tag)
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @tag.destroy

      redirect_to new_admin_question_path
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
