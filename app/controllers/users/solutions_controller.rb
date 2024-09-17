module Users
  class SolutionsController < ApplicationController
    before_action :set_solution, only: [ :show, :edit, :update ]
    before_action :set_question, only: :index
    def index
      @solutions = @question.solutions
    end

    def new
      @solution = Solution.new
    end

    def create
      solution_params
      @solution = Solution.new(solution_params)

      if @solution.save
        redirect_to question_path(@solution.question_id)
      else
        p "aaaaaaaaaaaaaaaaaaaaa", @solution.errors
      end
    end

    def edit
      @solution
    end

    def update
      if @solution.update()
        p "oba!"
      else
        p "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa", @solution.errors
      end
    end

    def show
    end

    private

    def solution_params
      params.require(:solution).permit(:title, :content, :user_id, :question_id)
    end

    def set_solution
      @solution = Solution.find(params[:id])
    end

    def set_question
      @question = Question.find(params[:question_id])
    end
  end
end
