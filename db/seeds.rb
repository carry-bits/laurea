# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
admin = User.create!(email: "mariana.trancoso@carrybits.com", full_name: "Mariana Negrão Trancoso", password: "12345678")
admin.confirm

user = User.create!(email: "bianca.ramos777@gmail.com", full_name: "Bianca Ramos", password: "12345678")
user.confirm

question = Question.create!(title: "Question 1", content: "How much is 2 + 2?")

choice_one = Choice.create!(content: "4", question_id: question.id, score: 1, identifier: "A")

choice_two = Choice.create!(content: "5", question_id: question.id, score: 0, identifier: "B")

tag_one = question.tags.create!(key: "year", value: "2024")

tag_two = question.tags.create!(key: "subject", value: "math")

submission_one = Submission.create!(question_id: question.id, user_id: user.id, choice_ids: [1, 2])
