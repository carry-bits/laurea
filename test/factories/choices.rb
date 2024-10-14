FactoryBot.define do
  factory :choice do
    question
    content { "Alternativa incorreta."}
    score { 0 }
    identifier { "A" }
  end

  factory :correct_choice, class: "Choice" do
    question
    content { "Alternativa correta."}
    score { 1 }
    identifier { "B" }
  end
end
