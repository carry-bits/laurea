module Users
  class SubmissionsController < ApplicationController
    before_action :set_question, only: %i[index show new create]
    before_action :set_submission, only: %i[show]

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

        if @submission.save
          result = Choice.find(@submission.choice_ids.first).score
          selected = Choice.find(@submission.choice_ids.first).identifier
          correct = @question.choices.find_by(score: 1).identifier

          respond_to do |format|
            format.turbo_stream do
              render turbo_stream: turbo_stream.replace(
                "result",
                template: "/users/submissions/result",
                locals: {
                  result: result,
                  question: @question,
                  selected: selected,
                  correct: correct
                }
              )
            end
          end
        else
          render :new, status: :unprocessable_entity
        end
      end
    end

    private

    def set_submission
      @submission = @question.submissions.find(params[:submission_id])
    end

    def set_question
      @question = Question.find(params[:question_id])
    end

    def submission_params
      params.require(:submission).permit(choice_ids: []).merge(user_id: current_user.id)
    end
  end
end
