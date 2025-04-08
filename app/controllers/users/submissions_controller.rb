module Users
  class SubmissionsController < ApplicationController
    before_action :set_question, only: %i[index show new create]
    before_action :set_submission, only: %i[show]

    def index
      @submissions = @question.submissions
    end

    def show
      @selected_choice_identifier = Choice.find(@submission.choice_ids.first).identifier
      @correct_choice_identifier = @question.choices.find_by(score: 1).identifier
    end

    def new
      @submission = @question.submissions.new
    end

    def create
      ActiveRecord::Base.transaction do
        @submission = @question.submissions.create!(submission_params)
        @submission.choices = Choice.where(id: submission_params[:choice_ids])

        if @submission.save
          achievements_creation = AchievementCreatorService.new(@submission)
          achievements_creation.call

          session[:achievement_ids] = achievements_creation.new_achievements.map(&:id)
          respond_to do |format|
            format.turbo_stream
          end
          # redirect_to question_path(@question, submission_id: @submission, return_url: params[:return_url])
        else
          render :new, status: :unprocessable_entity
        end
      end
    end

    private

    def set_submission
      @submission = @question.submissions.find(params[:submission_id] || params[:id])
    end

    def set_question
      @question = Question.find(params[:question_id])
    end

    def submission_params
      params.require(:submission).permit(:duration, :started_at, choice_ids: []).merge(user_id: current_user.id)
    end
  end
end
