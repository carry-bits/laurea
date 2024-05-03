module Admin
  class TagKeysController < ApplicationController
    before_action :set_tag_key, only: %i[show edit update destroy]

    def index
      @tag_keys = TagKey.all
    end

    def show; end

    def new
      @tag_key = TagKey.new
    end

    def create
      @tag_key = TagKey.new(tag_key_params)

      respond_to do |format|
        if @tag_key.save
          format.turbo_stream
          format.html { redirect_to admin_question_path(@tag_key) }
        else
          format.html { render :new, status: :unprocessable_entity }
        end
      end
    end

    def edit; end

    def update
      if @tag_key.update(tag_key_params)
        redirect_to admin_question_path(@tag_key)
      else
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @tag_key.destroy

      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to admin_question_path(@question), status: :see_other }
      end
    end

    private

    def set_tag_key
      @tag_key = TagKey.find(params[:id] || params[:tag_key_id])
    end

    def tag_key_params
      params.require(:tag_key).permit(:key)
    end
  end
end
