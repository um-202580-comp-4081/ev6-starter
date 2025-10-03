# frozen_string_literal: true

require 'rails_helper'

RSpec.feature 'Sign up', type: :feature do
  scenario 'visit page' do
    visit new_user_registration_path
    expect(page).to have_css('h2', text: /Sign up/i)
    expect(page).to have_field('Email')
    expect(page).to have_field('Password')
    expect(page).to have_field('Password confirmation')
  end

  scenario 'success' do
    visit new_user_registration_path
    fill_in 'Email', with: 'newuser@example.com'
    fill_in 'Password', with: 'password123'
    fill_in 'Password confirmation', with: 'password123'
    click_button 'Sign up'
    expect(page).to have_content(/Welcome|successfully/i)
    expect(page).to have_selector(:link_or_button, 'Sign Out')
  end

  scenario 'mismatched passwords', :js do
    visit new_user_registration_path
    fill_in 'Email', with: 'newuser@example.com'
    fill_in 'Password', with: 'password123'
    fill_in 'Password confirmation', with: 'wrong!'
    click_button 'Sign up'
    expect(page).to have_content(/error|doesn't match/i)
    expect(page).to have_current_path(new_user_registration_path)
  end
end
