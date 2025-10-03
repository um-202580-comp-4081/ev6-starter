# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'blog_posts/index', type: :view do
  let(:owner) { create(:user, :xavier) }
  let(:other) { create(:user, :yolanda) }

  it 'lists posts with author email; no TODO_AUTHOR' do
    assign(:blog_posts, [
             create(:blog_post, title: 'A', author: owner),
             create(:blog_post, title: 'B', author: owner)
           ])
    allow(view).to receive(:current_user).and_return(owner)
    render
    expect(rendered).to include(owner.email)
    expect(rendered).not_to include('TODO_AUTHOR')
  end

  it 'shows Edit/Delete for owner; hides for non-owner (by policy helper)' do
    # Simulate a current_user in view via helper stub
    allow(view).to receive(:current_user).and_return(owner)
    post = create(:blog_post, title: 'Owned', author: owner)
    assign(:blog_posts, [post])
    render
    expect(rendered).to match(/Edit/)
    expect(rendered).to match(/Delete/)
  end

  it 'hides Edit/Delete for non-owner (by policy helper)' do
    # Simulate a current_user in view via helper stub
    allow(view).to receive(:current_user).and_return(other)
    post = create(:blog_post, title: 'Owned', author: owner)
    assign(:blog_posts, [post])
    render
    expect(rendered).not_to match(/Edit/)
    expect(rendered).not_to match(/Delete/)
  end
end
