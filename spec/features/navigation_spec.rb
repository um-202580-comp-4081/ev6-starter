# frozen_string_literal: true

require 'rails_helper'

RSpec.feature 'Navigation', type: :feature do
  scenario 'root goes to index' do
    visit root_path
    expect(page).to have_current_path(blog_posts_path)
  end

  scenario 'index -> show -> back' do
    post = create(:blog_post, title: 'Click Me')
    visit blog_posts_path
    click_link 'Read', href: blog_post_path(post)
    expect(page).to have_current_path(blog_post_path(post))
    click_link 'Back'
    expect(page).to have_current_path(blog_posts_path)
  end
end
