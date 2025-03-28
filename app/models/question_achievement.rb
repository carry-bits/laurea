class QuestionAchievement < Achievement
  def name
    I18n.t("activerecord.attributes.achievement.type.question_achievement")
  end
end
