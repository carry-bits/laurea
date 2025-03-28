class ReviewAchievement < Achievement
  def name
    I18n.t("activerecord.attributes.achievement.type.review_achievement")
  end
end
