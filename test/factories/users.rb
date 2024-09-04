FactoryBot.define do
  factory :user do
    full_name { "Priscila Sabino" }
    email { "priscila@example.com" }
    password { "ValidPassword1!" }
    password_confirmation { "ValidPassword1!" }
    confirmed_at { Time.now }
  end
end
