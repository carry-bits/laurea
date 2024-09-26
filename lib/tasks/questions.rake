namespace :questions do
  desc "Backfill total_attempts and correct_attempts for existing questions"
  task backfill_attempts: :environment do
    Question.find_each do |question|
      first_submissions = question.submissions.where(id: question.submissions.select('MIN(id)').group(:user_id))

      total_attempts = first_submissions.count
      correct_attempts = first_submissions.joins(:choices).where(choices: { score: 1 }).count

      question.update(total_attempts: total_attempts, correct_attempts: correct_attempts)
    end
  end
end
