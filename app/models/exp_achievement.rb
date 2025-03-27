class ExpAchievement < Achievement
  def achievement_name
    I18n.t("activerecord.attributes.achievement.types.exp_achievement")
  end
end
