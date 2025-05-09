module Contests
  class SubmissionsController < ApplicationController
    before_action :set_contest, only: [ :create ]
    def create
      @question = contest.questions.find_by(id: params[:id])

      submission = Submission.new(contest: @contest, question: @question, user: current_user)

      if submission.save
        flash[:notice] = t("user.contests.success")
      else
        flash[:error] = t("user.contests.error")
      end
    end

    private

    def set_contest
      @contest = Contest.find(params[:contest_id])
    end
  end
end
