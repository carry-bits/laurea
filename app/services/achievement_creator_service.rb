class AchievementCreatorService
  # attr_reader :new_achievements

  def initialize(submission)
    @submission = submission
    @user = submission.user
    # @new_achievements = []
  end

  def call
    check_question_achievements
    check_exp_achievements
    check_review_achievements
  end

  private

  def check_question_achievements
    count_user_correct_submissions = @user.submissions.correct.select(:question_id).distinct.count

    QuestionAchievement.order(score: :asc).each do |achievement|
      next if count_user_correct_submissions < achievement.score
      next if @user.achievements.include?(achievement)

      create_user_achievement(achievement)
    end
  end

  def check_exp_achievements
    user_experience = @user.total_experience

    ExpAchievement.order(score: :asc).each do |achievement|
      next if user_experience < achievement.score
      next if @user.achievements.include?(achievement)

      create_user_achievement(achievement)
    end
  end

  def check_review_achievements
    count_user_reviewed_submissions = @user.submissions.reviewed.select(:question_id).distinct.count

    ReviewAchievement.order(score: :asc).each do |achievement|
      next if count_user_reviewed_submissions < achievement.score
      next if @user.achievements.include?(achievement)

      create_user_achievement(achievement)
    end
  end

  def create_user_achievement(achievement)
    UserAchievement.create!(user_id: @user.id, achievement_id: achievement.id)

    Turbo::StreamsChannel.broadcast_append_later_to("notifications_#{@user.id}", target: "achievement-modal", partial: "users/achievements/modal", locals: { achievement: achievement })
  end
end
