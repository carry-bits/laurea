class ReviewAchievement < Achievement
  def achievement_name
    I18n.t("activerecord.attributes.achievement.types.review_achievement")
  end
end
