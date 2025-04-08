class ChallengeProgressUpdaterService
  def initialize(submission)
    @submission = submission
    @user = submission.user
    @challenges = @user.challenges.daily
  end

  def call
    challenges_old_statuses = @challenges.map(&:completed?)

    @challenges.each do |challenge|
      challenge.update_progress(@submission.id)
    end

    challenges_new_statuses = @challenges.map {|challenge| challenge.completed?}

    if challenges_old_statuses != challenges_new_statuses
      completed_challenges_count = challenges_new_statuses.count(true)

      case completed_challenges_count
      when 1, 2
        Turbo::StreamsChannel.broadcast_append_later_to("notifications_#{@user.id}", target: "notification_modal", partial: "users/challenges/progress_modal")
      when 3
        Turbo::StreamsChannel.broadcast_append_later_to("notifications_#{@user.id}", target: "notification_modal", partial: "users/challenges/reward_modal")
      end
    end

    if @challenges.all?(&:completed?)  
      @user.update!(total_experience: @user.total_experience + 100)
    end
  end
end
