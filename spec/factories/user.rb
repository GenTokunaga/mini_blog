FactoryBot.define do
  factory :user do
    name  { Faker::Alphanumeric.alpha(number: 20) }
    email { Faker::Internet.email }
    password { Faker::Lorem.characters(number: 10) }
  end
end
