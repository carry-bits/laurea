namespace :users do
  desc "Populate username column in users"
  task populate_usernames: :environment do
    User.find_each do |user|
      user.generate_username
    end
  end
end
