module Users
  class ContestQuestionsController < ApplicationController
    def show
      @contest_question = ContestQuestion.find(params[:id])
      @contest_attempt = ContestAttempt.find_by(contest_id: @contest_question.contest_id)
      @accessed_at = Time.current
    end
  end
end
