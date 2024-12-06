namespace :submissions do
  desc "Backfill experience for submissions with nil duration"
  task backfill_experience: :environment do
    submissions = Submission.where(duration: nil)

    submissions.update!(duration: 0)

    submissions.group_by(&:user_id).each do |user_id, user_submissions|
      user_submissions.group_by(&:question_id).each do |question_id, question_submissions|
        correct_submissions = question_submissions.select(&:correct?)

        correct_submissions.each_with_index do |submission, index|
          first_time = index == 0

          QuestionExperienceGain.create!(
            user: submission.user,
            submission: submission,
            value: QuestionExperienceGain.calculate_experience(submission, first_time),
            first_time: first_time
          )
        end
      end
    end

    submissions.update!(duration: 180)
  end
end
