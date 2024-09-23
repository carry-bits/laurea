module Users
  class SolutionsController < ApplicationController
    before_action :set_question, only: [ :index, :show, :new, :create, :edit, :update, :destroy ]
    before_action :set_solution, only: [ :show, :edit, :update ]
    def index
      @solutions = @question.solutions.order(created_at: :desc)
    end

    def new
      @solution = @question.solutions.new
    end

    def create
      solution_params
      @solution = @question.solutions.new(solution_params)

      respond_to do |format|
        if @solution.save
          flash.now[:notice] = "Solução enviada com sucesso"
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
          flash.now[:notice] = "Solução atualizada com sucesso"
          format.turbo_stream do
            render turbo_stream: [
              turbo_stream.update(@solution),
              turbo_stream.prepend("flash", partial: "layouts/flash")
            ]
          end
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
        flash.now[:notice] = "Solução removida com sucesso"
        format.turbo_stream do
          render turbo_stream: [ turbo_stream.remove(@solution), turbo_stream.prepend("flash", partial: "layouts/flash") ]
        end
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
  end
end
