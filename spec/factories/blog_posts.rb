# frozen_string_literal: true

FactoryBot.define do
  factory :blog_post do
    association :author, factory: :user
    sequence(:title) { |n| "Post #{n}" }
    body { 'Body text for the post.' }
  end
end
