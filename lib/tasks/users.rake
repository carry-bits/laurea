namespace :users do
  desc "Populate username column in users"
  task populate_usernames: :environment do
    User.where(username: nil).find_each do |user|
      user.generate_username
      Rails.logger.info("Username generated for user #{user.id}")
    end
  end

  desc "Update users with nil experience to default 0"
  task update_default_total_experience: :environment do
    User.where(total_experience: nil).find_each do |user|
      user.update(total_experience: 0)
      Rails.logger.info("Experience updated for user #{user.id}")
    end
  end
end
