module Admin
  class DashboardsController < ApplicationController
    def index
      date_filter = params[:date_filter].presence || "7"
      days_ago = date_filter.to_i.days.ago

      @registrations_by_day = User.where("created_at >= ?", days_ago)
                                  .group("strftime('%d-%m', `created_at`)")
                                  .order("DATE(created_at)")
                                  .count

      @active_users = User.where("last_sign_in_at >= ?", days_ago)
                          .group("strftime('%d-%m', `created_at`)")
                          .order("DATE(created_at)")
                          .count

      @achievements_by_day = UserAchievement.where("created_at >= ?", days_ago)
                                            .group("strftime('%d-%m', `created_at`)")
                                            .order("DATE(created_at)")
                                            .count

      @challenges_done_by_day = ChallengeProgress.joins(:challenge)
                                                 .where('challenge_progresses.done >= challenges.goal')
                                                 .where("challenge_progresses.created_at >= ?", days_ago)
                                                 .group("strftime('%d-%m', challenge_progresses.created_at)")
                                                 .order("DATE(challenge_progresses.created_at)")
                                                 .count
                                                 
      @questions_answered_by_day = Submission.where("created_at >= ?", days_ago)
                                             .group("strftime('%d/%m', created_at)")
                                             .count
    end
  end
end