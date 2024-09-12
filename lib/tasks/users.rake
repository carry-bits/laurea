namespace :users do
  desc "Populate username column in users"
  task populate_usernames: :environment do
    User.where(username: nil).find_each do |user|
      user.generate_username
      Rails.logger.info("Username generated for user #{user.id}")
    end
  end
end
