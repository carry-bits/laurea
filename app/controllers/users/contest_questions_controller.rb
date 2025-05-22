module Users
  class ContestQuestionsController < ApplicationController
    def show
      @contest_question = ContestQuestion.find(params[:id])
      @accessed_at = Time.current
    end
  end
end
