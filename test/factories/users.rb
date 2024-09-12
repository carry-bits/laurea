FactoryBot.define do
  factory :user do
    full_name { "Person Test" }
    sequence(:username) { |n| "person#{n}.test" }
    sequence(:email) { |n| "person#{n}@email.com" }
    password { "ValidPassword1!" }
    password_confirmation { "ValidPassword1!" }
    confirmed_at { Time.now }
  end
end
