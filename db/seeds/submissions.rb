# math_submission = Submission.new(question_id: @ufpr_math_question.id, user_id: @user.id, started_at: Time.current.to_s)
# math_submission.choices << @math_choice_e
# math_submission.save!

# physics_submission = Submission.new(question_id: @ufpr_physics_question.id, user_id: @user.id, started_at: Time.current.to_s)
# physics_submission.choices << @physics_choice_d
# physics_submission.save!

# chemistry_submission = Submission.new(question_id: @ufpr_chemistry_question.id, user_id: @user.id, started_at: Time.current.to_s)
# chemistry_submission.choices << @chemistry_choice_a
# chemistry_submission.save!
# chemistry_submission = Submission.new(question_id: @ufpr_chemistry_question.id, user_id: @user.id, started_at: Time.current.to_s)
# chemistry_submission.choices << @chemistry_choice_b
# chemistry_submission.save!
# chemistry_submission_reviewed = Submission.new(question_id: @ufpr_chemistry_question.id, user_id: @user.id, started_at: Time.current.to_s)
# chemistry_submission_reviewed.choices << @chemistry_choice_c
# chemistry_submission_reviewed.save!

# biology_submission = Submission.new(question_id: @ufpr_biology_question.id, user_id: @user.id, started_at: Time.current.to_s)
# biology_submission.choices << @biology_choice_e
# biology_submission.save!

p "Created #{Submission.count} submissions"
