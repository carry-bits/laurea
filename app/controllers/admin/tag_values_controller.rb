module Admin
  class TagsController < ApplicationController

    def index
      @tag_values = TagValue.all
    end

    def show; end

    def new
      @tag_value = TagValue.new
    end

    def create
      @tag_value = TagValue.new(tag_value_params)

      respond_to do |format|
        if @tag_value.save
          format.turbo_stream
          format.html { redirect_to admin_question_path(@tag_value) }
        else
          format.html { render :new, status: :unprocessable_entity }
        end
      end
    end

    def edit; end

    def update
      if @tag_value.update(tag_value)
        redirect_to admin_question_path(@tag_value)
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @tag_value = TagValue.find(params[:id])
      @tag_value.destroy

      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to admin_question_path(@question), status: :see_other }
      end
    end

    private

    def tag_params
      params.require(:tag_value).permit(:key, :value)
    end
  end
end
