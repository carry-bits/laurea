module Users
  class SubmissionsController < ApplicationController
    before_action :set_question, only: %i[index show new create]
    before_action :set_submission, only: %i[show]

    def index
      @submissions = @question.submissions
    end

    def show; end

    def new
      @submission = @question.submissions.new
    end

    def create
      ActiveRecord::Base.transaction do
        @submission = @question.submissions.create!(submission_params)
        @submission.choices = Choice.where(id: submission_params[:choice_ids])

        if @submission.save
          selected = Choice.find(@submission.choice_ids.first).identifier
          correct = @question.choices.find_by(score: 1).identifier

          respond_to do |format|
            format.turbo_stream do
              render turbo_stream: turbo_stream.replace(
                "result",
                template: "/users/submissions/result",
                locals: {
                  submission: @submission,
                  question: @question,
                  selected: selected,
                  correct: correct
                }
              )
            end
          end
        else
          render :new, status: :unprocessable_entity
        end
      end
    end

    def streak
      user_id = current_user.id
      @submitted_today = Submission.where("user_id = ? AND DATE(created_at) = ?", user_id, Date.today).exists?

      streak_result = Submission.find_by_sql(["
        WITH daily_submissions AS (
          SELECT DISTINCT DATE(created_at) AS submission_date
          FROM submissions
          WHERE user_id = ?
        ),
        streaks AS (
          SELECT
            submission_date,
            DENSE_RANK() OVER (ORDER BY submission_date) -
            ROW_NUMBER() OVER (ORDER BY DATE(submissions.created_at, '-1 day')) AS streak_group
          FROM daily_submissions
          JOIN submissions ON DATE(submissions.created_at) = daily_submissions.submission_date
        )
        SELECT MAX(streak_count) AS streak_count
        FROM (
          SELECT COUNT(*) AS streak_count
          FROM streaks
          GROUP BY streak_group
        ) AS max_counts
      ", user_id]).first

      @streak = streak_result ? streak_result.streak_count.to_i : 0
    end

    private

    def set_submission
      @submission = @question.submissions.find(params[:submission_id])
    end

    def set_question
      @question = Question.find(params[:question_id])
    end

    def submission_params
      params.require(:submission).permit(choice_ids: []).merge(user_id: current_user.id)
    end
  end
end
