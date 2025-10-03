# frozen_string_literal: true

FactoryBot.define do
  factory :user do
    sequence(:email) { |n| "user#{n}@example.com" }
    password { 'password123' }

    trait :wendy do
      email { 'wendy@example.com' }
    end
    trait :xavier do
      email { 'xavier@example.com' }
    end
    trait :yolanda do
      email { 'yolanda@example.com' }
    end
    trait :zach do
      email { 'zach@example.com' }
    end
  end
end
