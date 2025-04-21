module UsersFavoriteSubjects
  SUBJECTS = [
    { name: "art", icon: "palette" },
    { name: "biology", icon: "microbiology" },
    { name: "spanish", icon: "language" },
    { name: "physics", icon: "rocket_launch" },
    { name: "philosophy", icon: "psychology_alt" },
    { name: "geography", icon: "public" },
    { name: "history", icon: "history_edu" },
    { name: "english", icon: "language" },
    { name: "literature", icon: "auto_stories" },
    { name: "math", icon: "calculate" },
    { name: "portuguese", icon: "abc" },
    { name: "chemistry", icon: "science" },
    { name: "sociology", icon: "diversity_3" }
  ]

  def self.icon_for(subject_name)
    SUBJECTS.find { |s| s[:name] == subject_name.to_s }&.dig(:icon) || "help_outline"
  end

  def self.label_for(subject_name)
    I18n.t("activerecord.attributes.tag/value.#{subject_name}")
  end

  def self.all_names
    SUBJECTS.map { |s| s[:name] }
  end
end
