module Users
  class ContestsController < ApplicationController
    def index
    end

    def new
      @contest = Contest.new()
    end

    def create
      @contest = ContestCreatorService.new(size: contest_params[:size], subjects: contest_params[:subjects], user_id: contest_params[:user_id] || nil).call
      redirect_to contest_path(@contest)
    end

    def select
      @contests = Contest.all
    end

    def custom
    end

    def result
      @contest = Contest.find(params[:contest_id])
      @contest_attempt = ContestAttempt.find_by(user: current_user, contest: @contest)
      @contest_questions_correction = @contest.contest_questions.map do |contest_question|
        question = contest_question.question
        question_contest_submission = question.submissions.find_by(contest_attempt_id: @contest_attempt.id)

        question_contest_submission.correct?
      end
    end

    def show
      @contest = Contest.find(params[:id])
      @contest_attempt = current_user.contest_attempts.find_by(contest_id: @contest.id)
    end

    def faq
    end

    private

    def contest_params
      params.require(:contest).permit(:user_id, :size, subjects: [])
    end
  end
end
