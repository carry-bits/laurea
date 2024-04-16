module Admin
  class TagsController < ApplicationController
    before_action :set_tag, only: %i[show edit update]
    before_action :set_question, only: %i[index new create edit destroy]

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
          format.html { redirect_to admin_question_path(@question) }
          format.turbo_stream { render turbo_stream: turbo_stream.update("new_tag", "") }
          format.turbo_stream { render turbo_stream: "admin/tags/index" }
        else
          format.html { render :new, status: :unprocessable_entity }
        end
      end
    end

    def edit
      @tags = @question.tags
    end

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

      redirect_to admin_question_tags_path(@tag.taggable_id), status: :see_other
    end

    private

    def set_question
      @question = Question.find(params[:question_id])
    end

    def set_tag
      @tag = Tag.find(params[:id])
    end

    def tag_params
      params.require(:tag).permit(tag_key_attributes: [:id, :key], tag_value_attributes: [:id, :value])
    end
  end
end
