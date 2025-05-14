module Users
  class ContestsController < ApplicationController
    def create
      @contest = ContestCreatorService.new(user_id: current_user.id, size: params[:size], subjects: params[:subjects]).call
      redirect_to contest_path(@contest)
    end

    def index
    end
  end
end
