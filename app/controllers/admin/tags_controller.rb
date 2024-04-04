module Admin
  class TagsController < ApplicationController
    before_action :set_tag, only: %i[show edit update]
    before_action :set_question, only: %i[index new create destroy]

    def index
      @tags = @question.tags
    end

    def show; end

    def new
      @tag = Tag.new
      @tag.build_tag_key
      @tag.build_tag_value
    end

    def create
      @tag = @question.tags.new(tag_params)

      respond_to do |format|
        if @tag.save
          format.turbo_stream
          format.html { redirect_to admin_question_path(@question) }
        else
          format.html { render :new, status: :unprocessable_entity }
        end
      end
    end

    def edit; end

    def update
      if @tag.update(tag_params)
        redirect_to admin_question_path(@tag)
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @tag = @question.tags.find(params[:id])
      @tag.destroy

      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to admin_question_path(@question), status: :see_other }
      end
    end

    private

    def set_question
      @question = Question.find(params[:question_id])
    end

    def set_tag
      @tag = Tag.find(params[:id])
    end

    def tag_params
      params.require(:tag).permit(:tag_key_id, :tag_value_id, tag_key_attributes: [:id, :key], tag_value_attributes: [:id, :value])
    end
  end
end
