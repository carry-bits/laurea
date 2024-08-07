math_submission = Submission.new(question_id: MATH_QUESTION.id, user_id: USER.id)
math_submission.choices << MATH_CHOICE_E
math_submission.save!

physics_submission = Submission.new(question_id: PHYSICS_QUESTION.id, user_id: USER.id)
physics_submission.choices << PHYSICS_CHOICE_D
physics_submission.save!

chemistry_submission = Submission.new(question_id: CHEMISTRY_QUESTION.id, user_id: USER.id)
chemistry_submission.choices << CHEMISTRY_CHOICE_B
chemistry_submission.choices << CHEMISTRY_CHOICE_C
chemistry_submission.save!

biology_submission = Submission.new(question_id: BIOLOGY_QUESTION.id, user_id: USER.id)
biology_submission.choices << BIOLOGY_CHOICE_E
biology_submission.save!

p "Created #{Submission.count} submissions"

