FactoryBot.define do
  factory :question do
    sequence(:title) { |n| "Português - UF#{n}" }
    content { "Assinale a alternativa corretamente pontuada." }
  end
end
