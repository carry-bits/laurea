class QuestionAchievement < Achievement
  def achievement_name
    I18n.t("activerecord.attributes.achievement.types.question_achievement")
  end
end
