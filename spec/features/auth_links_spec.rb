# frozen_string_literal: true

require 'rails_helper'

RSpec.feature 'Authentication links in layout', type: :feature do
  scenario 'signed out: sees Sign In / Sign Up; no Sign Out; no TODO_LINK' do
    visit root_path
    expect(page).to have_selector(:link_or_button, 'Sign In')
    expect(page).to have_selector(:link_or_button, 'Sign Up')
    expect(page).to have_no_selector(:link_or_button, 'Sign Out')
    expect(page).to have_no_content('TODO_LINK')
  end

  scenario 'signed in: sees Sign Out; no Sign In/Sign Up; no TODO_LINK' do
    user = create(:user, :wendy)
    sign_in user
    visit root_path
    expect(page).to have_selector(:link_or_button, 'Sign Out')
    expect(page).to have_no_selector(:link_or_button, 'Sign In')
    expect(page).to have_no_selector(:link_or_button, 'Sign Up')
    expect(page).to have_no_content('TODO_LINK')
  end

  scenario 'TODO_LINK removed on index, show, new pages' do
    post = create(:blog_post)
    visit blog_posts_path
    expect(page).to have_no_content('TODO_LINK')
    visit blog_post_path(post)
    expect(page).to have_no_content('TODO_LINK')
    # new requires auth; still ensure layout renders without TODO_LINK
    sign_in create(:user)
    visit new_blog_post_path
    expect(page).to have_no_content('TODO_LINK')
  end
end
