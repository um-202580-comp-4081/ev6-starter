# frozen_string_literal: true

require 'rails_helper'

RSpec.feature 'Sign in / out', type: :feature do
  let!(:user) { create(:user, email: 'wendy@example.com', password: 'secret123') }

  scenario 'visit sign in' do
    visit new_user_session_path
    expect(page).to have_css('h2', text: /Log in/i)
    expect(page).to have_field('Email')
    expect(page).to have_field('Password')
  end

  scenario 'successful sign in' do
    visit new_user_session_path
    fill_in 'Email', with: 'wendy@example.com'
    fill_in 'Password', with: 'secret123'
    click_button 'Log in'
    expect(page).to have_content(/Signed in/i)
    expect(page).to have_selector(:link_or_button, 'Sign Out')
  end

  scenario 'failed sign in' do
    visit new_user_session_path
    fill_in 'Email', with: 'wendy@example.com'
    fill_in 'Password', with: 'wrong'
    click_button 'Log in'
    expect(page).to have_content(/Invalid|incorrect/i)
    expect(page).to have_selector(:link_or_button, 'Sign In')
  end

  scenario 'sign out' do
    sign_in user
    visit root_path
    click_on 'Sign Out'
    expect(page).to have_content(/Signed out/i)
    expect(page).to have_selector(:link_or_button, 'Sign In')
  end
end
