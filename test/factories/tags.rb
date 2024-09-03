FactoryBot.define do
  factory :tag do
    key { "year" }
    key { "2024" }
    association :taggable, factory: :question
  end
end