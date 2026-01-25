FactoryBot.define do
  factory :post do
    content { Faker::Alphanumeric.alpha(number: 140) }
    user
  end
end
