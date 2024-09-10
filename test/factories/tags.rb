FactoryBot.define do
  factory :tag do
    key { "year" }
    value { "2024" }
    association :taggable, factory: :question
  end
end
