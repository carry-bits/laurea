class SubmissionsController < ApplicationController
  before_action :set_submission, only: %i[show]

  def index
    @submissions = Submission.all
  end

  def show
    @submission
  end

  def new
    @submission = Submission.new
  end

  def create
    ActiveRecord::Base.transaction do
      @submission = Submission.create!(question_id: params[:question_id], user_id: params[:user_id])

      @submission.choices = Choice.where(id: submission_params)
      @submission.save!
    end
  end

  private

  def set_submission
    @submission = Submission.find(params[:id])
  end

  def submission_params
    params.require(:submission).permit(params[:choice_ids])
  end
end
