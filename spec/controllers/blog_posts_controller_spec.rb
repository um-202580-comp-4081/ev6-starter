# frozen_string_literal: true

require 'rails_helper'

RSpec.describe BlogPostsController, type: :controller do
  render_views

  let(:owner) { create(:user, :zach) }
  let(:other) { create(:user, :yolanda) }
  let!(:post_record) { create(:blog_post, title: 'Owned', author: owner) }

  describe 'authentication guards' do
    it 'redirects guest from new' do
      get :new
      expect(response).to redirect_to(new_user_session_path)
    end

    it 'redirects guest from edit' do
      get :edit, params: { id: post_record.id }
      expect(response).to redirect_to(new_user_session_path)
    end
  end

  describe 'ownership enforcement' do
    it 'allows owner to edit' do
      sign_in owner
      get :edit, params: { id: post_record.id }
      expect(response).to be_successful
    end

    it 'blocks non-owner edit' do
      sign_in other
      get :edit, params: { id: post_record.id }
      expect(response).to redirect_to(blog_posts_path)
      expect(flash[:alert] || flash[:error]).to be_present
    end

    it 'blocks non-owner update via PATCH' do
      sign_in other
      patch :update, params: { id: post_record.id, blog_post: { title: 'Hacked' } }
      expect(response).to redirect_to(blog_posts_path)
      post_record.reload
      expect(post_record.title).to eq('Owned')
    end

    it 'blocks non-owner destroy via DELETE' do
      sign_in other
      expect do
        delete :destroy, params: { id: post_record.id }
      end.not_to change(BlogPost, :count)
      expect(response).to redirect_to(blog_posts_path)
    end
  end

  describe 'create author attribution' do
    it 'ignores forged user_id and assigns current_user' do
      sign_in other
      expect do
        post :create, params: { blog_post: { title: 'Forged', body: 'x', user_id: owner.id } }
      end.to change(BlogPost, :count).by(1)
      expect(BlogPost.last.author).to eq(other)
    end
  end
end
