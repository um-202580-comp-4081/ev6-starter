# frozen_string_literal: true

require 'rails_helper'

RSpec.feature 'Protected actions require sign in', type: :feature do
  scenario 'guest redirected from new' do
    visit new_blog_post_path
    expect(page).to have_current_path(new_user_session_path)
    expect(page).to have_content(/sign in|authenticate/i)
  end

  scenario 'guest redirected from edit' do
    post = create(:blog_post, title: 'Restricted')
    visit edit_blog_post_path(post)
    expect(page).to have_current_path(new_user_session_path)
  end
end
