# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'BlogPosts server-side authorization', type: :request do
  let(:owner) { create(:user, :zach) }
  let(:other) { create(:user, :yolanda) }
  let!(:post_record) { create(:blog_post, title: 'Zach’s Post', author: owner) }

  it 'non-owner cannot PATCH directly' do
    sign_in other
    patch blog_post_path(post_record), params: { blog_post: { title: 'Hacked' } }
    expect(response).to redirect_to(blog_posts_path).or redirect_to(blog_post_path(post_record))
    follow_redirect!
    expect(response.body).to match(/not authorized|permission/i)
    expect(post_record.reload.title).to eq('Zach’s Post')
  end

  it 'non-owner cannot DELETE directly' do
    sign_in other
    expect do
      delete blog_post_path(post_record)
    end.not_to change(BlogPost, :count)
    expect(response).to redirect_to(blog_posts_path).or redirect_to(blog_post_path(post_record))
  end

  it 'root routes to blog_posts#index' do
    get '/'
    expect(response).to redirect_to('/blog_posts')
  end
end
