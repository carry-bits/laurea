module Contests
  class SubmissionsController < ApplicationController
    def create
      contest = Contest.find(params[:contest_id])
      question = contest.questions.find_by(id: params[:id])

      submission = Submission.new(contest: contest, question: question, user: current_user)

      if submission.save
        flash[:notice] = t("user.contests.success")
      else
        flash[:error] = t("user.contests.error")
      end
    end
  end
end
