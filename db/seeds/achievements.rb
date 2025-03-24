<<<<<<< HEAD
marathonist_i = QuestionAchievement.create!(level: 1, score: 2, name: "Maratonista", description: "Você respondeu 2 questões na Laurea. Continue assim!")
marathonist_ii = QuestionAchievement.create!(level: 2, score: 4, name: "Maratonista", description: "Você respondeu 4 questões na Laurea. Confie no processo!")
marathonist_iii = QuestionAchievement.create!(level: 3, score: 6, name: "Maratonista", description: "Você respondeu 6 questões na Laurea. Mandou bem!")
marathonist_i.badge_image.attach(io: File.open(Rails.root.join('test', 'files', 'marathonist_i.png')), filename: 'marathonist_i.png')
marathonist_ii.badge_image.attach(io: File.open(Rails.root.join('test', 'files', 'marathonist_ii.png')), filename: 'marathonist_ii.png')
marathonist_iii.badge_image.attach(io: File.open(Rails.root.join('test', 'files', 'marathonist_iii.png')), filename: 'marathonist_iii.png')
=======
marathonist_i = QuestionAchievement.create!(level: 1, score: 2, name: "Marathonist I", description: "Você respondeu 2 questões na Laurea. Continue assim!")
QuestionAchievement.create!(level: 2, score: 4, name: "Marathonist II", description: "Você respondeu 4 questões na Laurea. Confie no processo!")
QuestionAchievement.create!(level: 3, score: 6, name: "Marathonist III", description: "Você respondeu 6 questões na Laurea. Mandou bem!")
marathonist_i.badge_image.attach(io: File.open(Rails.root.join('test', 'files', 'maratonista_i.png')), filename: 'maratonista_i.png')
>>>>>>> 6416843 (feat: add badge_image to achievements)

review_machine_i = ReviewAchievement.create!(level: 1, score: 2, name: "Máquina de Revisão", description: "Você corrigiu 2 questões na Laurea. Revisar é evoluir!")
review_machine_ii = ReviewAchievement.create!(level: 2, score: 4, name: "Máquina de Revisão", description: "Você corrigiu 4 questões na Laurea. Siga firme!")
review_machine_iii = ReviewAchievement.create!(level: 3, score: 6, name: "Máquina de Revisão", description: "Você corrigiu 6 questões na Laurea. Impecável!")
review_machine_i.badge_image.attach(io: File.open(Rails.root.join('test', 'files', 'review_machine_i.png')), filename: 'review_machine_i.png')
review_machine_ii.badge_image.attach(io: File.open(Rails.root.join('test', 'files', 'review_machine_ii.png')), filename: 'review_machine_ii.png')
review_machine_iii.badge_image.attach(io: File.open(Rails.root.join('test', 'files', 'review_machine_iii.png')), filename: 'review_machine_iii.png')

wisdow_voice_i = ExpAchievement.create!(level: 1, score: 100, name: "Voz da Sabedoria", description: "Você alcançou 100 de XP na Laurea. Sabedoria é treino diário!")
wisdow_voice_ii = ExpAchievement.create!(level: 2, score: 150, name: "Voz da Sabedoria", description: "Você alcançou 150 de XP. Continue cultivando o saber!")
wisdow_voice_iii = ExpAchievement.create!(level: 3, score: 200, name: "Voz da Sabedoria", description: "Você alcançou 200 de XP. Um verdadeiro mestre!")
wisdow_voice_i.badge_image.attach(io: File.open(Rails.root.join('test', 'files', 'wisdow_voice_i.png')), filename: 'wisdow_voice_i.png')
wisdow_voice_ii.badge_image.attach(io: File.open(Rails.root.join('test', 'files', 'wisdow_voice_ii.png')), filename: 'wisdow_voice_ii.png')
wisdow_voice_iii.badge_image.attach(io: File.open(Rails.root.join('test', 'files', 'wisdow_voice_iii.png')), filename: 'review_machine_iii.png')

p "Created #{QuestionAchievement.count} question achievements"
p "Created #{ReviewAchievement.count} review achievements"
p "Created #{ExpAchievement.count} exp achievements"
