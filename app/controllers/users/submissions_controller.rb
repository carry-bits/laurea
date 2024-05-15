module Users
  class SubmissionsController < ApplicationController
    before_action :set_submission, only: %i[show]
    before_action :set_question, only: %i[index show new create]

    def index
      @submissions = @question.submissions
    end

    def show; end

    def new
      @submission = @question.submissions.new
    end

    def create
      ActiveRecord::Base.transaction do
        @submission = @question.submissions.create!(submission_params)

        @submission.choices = Choice.where(id: submission_params[:choice_ids])
        @submission.save!
      end
    end

    private

    def set_submission
      @submission = @question.submission.find(params[:id])
    end

    def set_question
      @question = Question.find(params[:question_id])
    end

    def submission_params
      params.require(:submission).permit(choice_ids: []).merge(user_id: current_user.id)
    end
  end
end
