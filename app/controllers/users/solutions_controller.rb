module Users
  class SolutionsController < ApplicationController
    def index
      @solutions = Solution.all
    end

    def new
      @solution = Solution.new
    end

    def create
      create_params
      @solution = Solution.new(create_params)

      if @solution.save
        redirect_to question_path(@solution.question_id)
      else
        p "aaaaaaaaaaaaaaaaaaaaa", @solution.errors
      end
    end
    private

    def create_params
      params.require(:solution).permit(:title, :content, :user_id, :question_id)
    end
  end
end
