class Users::VotesController < ApplicationController
  before_action :set_solution
  before_action :set_vote, only: [ :edit, :update ]

  def index
    @votes = @solution.votes
  end

  def new
    @vote = @solution.votes.new()
  end

  def create
    @vote = @solution.votes.new(vote_params)

    if @vote.save
      p "deuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuu"
    else
      p "errrrrrrrrrrrrrrrrrrrrrrrrrrooooooooooooooooooo", @vote.errors
    end
  end

  def edit
  end

  def update
    if @vote.update
      p "deuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuuu"
    else
      p "errrrrrrrrrrrrrrrrrrrrrrrrrrooooooooooooooooooo", @vote.errors
    end
  end

  private

  def set_solution
    @solution = Solution.find(params[:solution_id])
  end

  def vote_params
    params.require(:vote).permit(:user_id, :solution_id, :action)
  end
end
