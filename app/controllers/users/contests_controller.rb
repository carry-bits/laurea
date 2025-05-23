module Users
  class ContestsController < ApplicationController
    def index
    end

    def new
      @contest = Contest.new()
    end

    def create
      @contest = ContestCreatorService.new(size: contest_params[:size], subjects: contest_params[:subjects]).call
      redirect_to contest_path(@contest)
    end

    def select
      @contests = Contest.all
    end

    def custom
    end

    def result
      @contest = Contest.find(params[:contest_id])
    end

    def show
      @contest = Contest.find(params[:id])
    end
    
    private

    def contest_params
      params.require(:contest).permit(:user_id, :size, subjects: [])
    end
  end
end
