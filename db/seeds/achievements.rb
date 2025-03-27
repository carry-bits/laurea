marathonist_i = QuestionAchievement.create!(level: 1, score: 2, name: "Marathonist I", description: "Você respondeu 2 questões na Laurea. Continue assim!")
QuestionAchievement.create!(level: 2, score: 4, name: "Marathonist II", description: "Você respondeu 4 questões na Laurea. Confie no processo!")
QuestionAchievement.create!(level: 3, score: 6, name: "Marathonist III", description: "Você respondeu 6 questões na Laurea. Mandou bem!")
marathonist_i.badge_image.attach(io: File.open(Rails.root.join('test', 'fixtures', 'files', 'marathonist_i.png')), filename: 'marathonist_i.png')

ReviewAchievement.create!(level: 1, score: 2, name: "ReviewMachine I", description: "Você corrigiu 2 questões na Laurea. Revisar é evoluir!")
ReviewAchievement.create!(level: 2, score: 4, name: "ReviewMachine II", description: "Você corrigiu 4 questões na Laurea. Siga firme!")
ReviewAchievement.create!(level: 3, score: 6, name: "ReviewMachine III", description: "Você corrigiu 6 questões na Laurea. Impecável!")

ExpAchievement.create!(level: 1, score: 100, name: "WisdomVoice I", description: "Você alcançou 100 de XP na Laurea. Sabedoria é treino diário!")
ExpAchievement.create!(level: 2, score: 150, name: "WisdomVoice II", description: "Você alcançou 150 de XP. Continue cultivando o saber!")
ExpAchievement.create!(level: 3, score: 200, name: "WisdomVoice III", description: "Você alcançou 200 de XP. Um verdadeiro mestre!")

p "Created #{QuestionAchievement.count} question achievements"
p "Created #{ReviewAchievement.count} review achievements"
p "Created #{ExpAchievement.count} exp achievements"
