# frozen_string_literal: true

require 'rails_helper'

RSpec.feature 'Create blog post (ownership)', type: :feature do
  let!(:xavier) { create(:user, :xavier) }

  scenario 'visit new page' do
    sign_in xavier
    visit new_blog_post_path
    expect(page).to have_css('h1', text: /New Blog Post/i)
    expect(page).to have_field('Title')
    expect(page).to have_field('Body')
  end

  scenario 'create success sets author to current_user' do
    sign_in xavier
    visit new_blog_post_path
    fill_in 'Title', with: 'Donuts'
    fill_in 'Body', with: 'Mmm… donuts!'
    click_on('Create Blog post')
    expect(page).to have_content('Blog post was successfully created')
    expect(page).to have_content(xavier.email)
    expect(BlogPost.last.author).to eq(xavier)
  end

  scenario 'validation errors keep user on form' do
    sign_in xavier
    visit new_blog_post_path
    fill_in 'Title', with: '' # invalid
    click_on('Create Blog post')
    expect(page).to have_content(/can't/i)
    expect(page).to have_current_path(blog_posts_path) # or remain on new, depending on implementation with turbo
  end

  scenario 'forged user_id ignored; author remains current_user' do
    sign_in xavier
    evil = create(:user, :zach)
    visit new_blog_post_path
    fill_in 'Title', with: 'Forged'
    fill_in 'Body', with: 'Trying to steal attribution'
    # If you have user_id in the form (you shouldn't), this ensures it’s ignored.
    # Capybara cannot set hidden params easily; the controller spec enforces this.
    click_on('Create Blog post')
    expect(BlogPost.last.author).to eq(xavier)
  end
end
