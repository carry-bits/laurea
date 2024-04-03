# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
user = User.create!(email: "mariana.trancoso@carrybits.com", full_name: "Mariana Negrão Trancoso", password: "12345678")
user.confirm

question = Question.create!(title: "Question 1", content: "How much is 2 + 2?")

choice_one = Choice.create!(content: "4", question_id: question.id, score: 1)

choice_two = Choice.create!(content: "5", question_id: question.id, score: 0)

tag_key_one = TagKey.create!(key: "year")

tag_key_two = TagKey.create!(key: "subject")

tag_value_one = TagValue.create!(value: "2024")

tag_value_two = TagValue.create!(value: "math")

tag_one = question.tags.create!(tag_key_id: tag_key_one.id, tag_value_id: tag_value_one.id)

tag_two = question.tags.create!(tag_key_id: tag_key_two.id, tag_value_id: tag_value_two.id)

submission_one = Submission.create!(question_id: question.id, user_id: user.id, choice_ids: [1, 2])
