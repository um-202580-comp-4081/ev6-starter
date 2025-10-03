# frozen_string_literal: true

require 'rails_helper'

RSpec.describe BlogPost, type: :model do
  it { is_expected.to belong_to(:author) }

  it 'validates presence of title' do
    post = build(:blog_post, title: '')
    expect(post).not_to be_valid
    expect(post.errors[:title]).to be_present
  end

  it 'cannot exist without a user (belongs_to presence)' do
    post = build(:blog_post, author: nil)
    expect(post).not_to be_valid
    expect(post.errors[:author]).to be_present
  end
end
