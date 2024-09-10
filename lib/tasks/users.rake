namespace :users do
  desc "Populate username column in users"
  task populate_usernames: :environment do
    User.find_each do |user|
      names = user.full_name.split
      base_username = names.length > 1 ? (names[0] + "." + names[-1]) : names[0]
      base_username = base_username.downcase
      username = base_username


      while User.exists?(username: username)
        random_number = rand(100..999).to_s
        username = "#{base_username}#{random_number}"
      end

      user.update(username: username)
    end
  end
end
