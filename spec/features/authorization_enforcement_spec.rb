# frozen_string_literal: true

require 'rails_helper'

RSpec.feature 'Owner-only edit/update/destroy', type: :feature do
  let!(:zach) { create(:user, :zach, password: 'sax12345') }
  let!(:yolanda) { create(:user, :yolanda, password: 'skate123') }
  let!(:post) { create(:blog_post, title: 'Science Fair', author: zach) }

  # scenario 'owner sees edit/delete on show' do
  #   sign_in zach
  #   visit blog_post_path(post)
  #   expect(page).to have_selector(:link_or_button, 'Edit')
  #   expect(page).to have_selector(:link_or_button, 'Delete')
  # end

  scenario 'non-owner does not see edit/delete on index row' do
    sign_in yolanda
    # visit blog_post_path(post)
    # expect(page).to have_no_selector(:link_or_button, 'Edit')
    # expect(page).to have_no_selector(:link_or_button, 'Delete')

    visit blog_posts_path
    within(:xpath, "//tr[.//a[text()='#{post.title}'] or .//td[contains(.,'#{post.title}')]]") do
      expect(page).to have_no_selector(:link_or_button, 'Edit')
      expect(page).to have_no_selector(:link_or_button, 'Delete')
    end
  end

  scenario 'owner sees edit/delete in index row' do
    sign_in zach
    visit blog_posts_path
    within(:xpath, "//tr[.//a[text()='#{post.title}'] or .//td[contains(.,'#{post.title}')]]") do
      expect(page).to have_selector(:link_or_button, 'Edit')
      expect(page).to have_selector(:link_or_button, 'Delete')
    end
  end

  scenario 'non-owner blocked when visiting edit directly' do
    sign_in yolanda
    visit edit_blog_post_path(post)
    expect(page).to have_current_path(blog_posts_path).or have_current_path(blog_post_path(post))
    expect(page).to have_content(/not authorized|permission/i)
  end

  scenario 'owner can update' do
    sign_in zach
    visit edit_blog_post_path(post)
    fill_in 'Title', with: 'Regional Science Fair'
    click_button('Update Blog post')
    expect(page).to have_content('successfully updated')
    expect(page).to have_content('Regional Science Fair')
  end

  scenario 'owner can destroy' do
    sign_in zach
    visit blog_posts_path(post)
    click_button 'Delete'
    expect(page).to have_current_path(blog_posts_path)
    expect(page).to have_content('successfully destroyed')
    expect(page).to have_no_content('Science Fair')
  end
end
