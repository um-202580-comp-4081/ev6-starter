# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'blog_posts/show', type: :view do
  let(:owner) { create(:user, :zach) }
  let(:post_record) { create(:blog_post, title: 'Science Fair', author: owner) }

  before { assign(:blog_post, post_record) }

  it 'displays author email' do
    render
    expect(rendered).to include(owner.email)
  end
end
