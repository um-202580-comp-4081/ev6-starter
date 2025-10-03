# frozen_string_literal: true

require 'rails_helper'

RSpec.feature 'Public access to blog posts', type: :feature do
  let!(:author) { create(:user, :zach) }
  let!(:post1)  { create(:blog_post, title: 'Hello', author: author) }
  let!(:post2)  { create(:blog_post, title: 'World', author: author) }

  scenario 'guest sees index with author emails' do
    visit blog_posts_path
    expect(page).to have_css('h1', text: /Blog Posts/i)
    expect(page).to have_content('Hello')
    expect(page).to have_content('World')
    expect(page).to have_content(author.email)
    expect(page).to have_selector(:link_or_button, 'New Blog Post')
  end

  scenario 'guest sees show without edit/delete' do
    visit blog_post_path(post1)
    expect(page).to have_css('h1', text: post1.title)
    expect(page).to have_content(post1.body)
    expect(page).to have_content(author.email)
    expect(page).to have_no_selector(:link_or_button, 'Edit')
    expect(page).to have_no_selector(:link_or_button, 'Delete')
  end

  scenario 'signed-in user can also view index and show' do
    sign_in create(:user, :wendy)
    visit blog_posts_path
    expect(page).to have_content('Hello')
    click_link 'Read', href: blog_post_path(post1)
    expect(page).to have_current_path(blog_post_path(post1))
    expect(page).to have_content(author.email)
  end

  scenario 'index never shows TODO_AUTHOR' do
    visit blog_posts_path
    expect(page).to have_no_content('TODO_AUTHOR')
  end
end
