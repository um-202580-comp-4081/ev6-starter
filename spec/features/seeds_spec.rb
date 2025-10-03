# frozen_string_literal: true

require 'rails_helper'

RSpec.feature 'Seeds', type: :feature do
  scenario 'loading seeds creates expected users and associations' do
    Rails.application.load_seed
    expect(User.exists?(email: 'homer@email.com')).to be true
    expect(User.exists?(email: 'bart@email.com')).to be true
    expect(User.exists?(email: 'lisa@email.com')).to be true
    expect(User.find_by(email: 'homer@email.com').posts.count).to eq 2
    expect(User.find_by(email: 'bart@email.com').posts.count).to eq 2
    expect(User.find_by(email: 'lisa@email.com').posts.count).to eq 2
  end
end
