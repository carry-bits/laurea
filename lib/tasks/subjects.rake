namespace :subjects do
  desc "Create favorite subjects"
  task create_favorite_subjects: :environment do
    require Rails.root.join("app/lib/users_favorite_subjects")

    UsersFavoriteSubjects::SUBJECTS.each_key do |subject_name|
      FavoriteSubject.create!(name: subject_name)
    end

    puts "✅ Subjects successfully created"
  end
end
