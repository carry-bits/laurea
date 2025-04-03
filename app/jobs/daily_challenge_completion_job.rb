class DailyChallengeCompletionJob < ApplicationJob
  def perform(user_id)
    user = User.find_by(id: user_id)

    daily_challenges = user.challenges.daily
    completed_challenges_count = daily_challenges.select(&:completed?).count
   
    case completed_challenges_count
      when 1, 2
        Turbo::StreamsChannel.broadcast_append_to("notifications_#{user_id}", target: "notification_modal", partial: "users/challenges/challenge_modal",
      )
      when 3
        Turbo::StreamsChannel.broadcast_append_to(
        "notifications_#{user_id}",
        target: "notification_modal",
        partial: "users/challenges/challenge_modal",
      )
    end

    return unless daily_challenges.all?(&:completed?) 

    user.update!(total_experience: user.total_experience + 100)
  end
end
