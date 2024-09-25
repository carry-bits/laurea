FactoryBot.define do
  factory :submission do
    user
    question

    transient do
      choices { [] }
    end

    after(:build) do |submission, evaluator|
      submission.choices = evaluator.choices if evaluator.choices.present?
    end
  end
end
