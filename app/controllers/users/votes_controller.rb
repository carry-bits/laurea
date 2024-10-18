module Users
  class VotesController < ApplicationController
    before_action :set_solution
    before_action :set_vote, only: [ :edit, :update, :destroy ]

    def index
      @votes = @solution.votes
    end

    def new
      @vote = @solution.votes.new
    end

    def create
      @vote = @solution.votes.new(vote_params)

      respond_to do |format|
        if @vote.save
          format.turbo_stream
        else
          format.html { render :new, status: :unprocessable_entity }
        end
      end
    end

    def edit
    end

    def update
      respond_to do |format|
        if @vote.update(vote_params)
          format.html { redirect_to edit_question_solution_vote_url(solution_id: @solution.id, id: @vote.id) }
        else
          format.html { render :edit, status: :unprocessable_entity }
        end
      end
    end

    def destroy
      @vote.destroy

      respond_to do |format|
        format.turbo_stream
      end
    end

    private

    def set_solution
      @solution = Solution.find(params[:solution_id])
    end

    def set_vote
      @vote = Vote.find(params[:id])
    end

    def vote_params
      params.require(:vote).permit(:user_id, :solution_id, :action)
    end
  end
end
