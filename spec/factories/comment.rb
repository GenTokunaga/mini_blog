FactoryBot.define do
  factory :comment do
    post
    user
    content { Faker::Alphanumeric.alpha(number: 140) }
  end
end
