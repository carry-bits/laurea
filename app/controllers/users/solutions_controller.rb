module Users
  class SolutionsController < ApplicationController
    before_action :set_question, only: [ :index, :show, :new, :create, :edit, :update, :destroy ]
    before_action :set_solution, only: [ :show, :edit, :update ]
    before_action :check_if_question_answered, only: [ :index ]

    def index
      @solutions = @question.solutions.order(created_at: :desc)
    end

    def new
      @solution = @question.solutions.new
    end

    def create
      @solution = @question.solutions.new(solution_params)

      respond_to do |format|
        if @solution.save
          flash.now[:notice] = t("messages.solution.create.success")
          format.turbo_stream
        else
          format.html { render :new, status: :unprocessable_entity }
        end
      end
    end

    def edit
      @question.solutions.find(@solution.id)
    end

    def update
      respond_to do |format|
        if @solution.update(solution_params)
          flash.now[:notice] = t("messages.solution.update.success")
          format.turbo_stream
        else
          format.html { render :edit, status: :unprocessable_entity }
        end
      end
    end

    def show
    end

    def destroy
      @solution = @question.solutions.find(params[:id])
      @solution.destroy

      respond_to do |format|
        flash.now[:notice] = t("messages.solution.destroy.success")
        format.turbo_stream
      end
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

    def check_if_question_answered
      @question_answered = @question.submissions.where(user_id: current_user.id).exists?
    end
  end
end
