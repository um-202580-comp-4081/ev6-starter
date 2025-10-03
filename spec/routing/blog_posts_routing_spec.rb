# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'BlogPosts routing', type: :routing do
  it { expect(get: '/blog_posts').to route_to('blog_posts#index') }
  it { expect(get: '/blog_posts/new').to route_to('blog_posts#new') }
  it { expect(post: '/blog_posts').to route_to('blog_posts#create') }
  it { expect(get: '/blog_posts/1').to route_to('blog_posts#show', id: '1') }
  it { expect(get: '/blog_posts/1/edit').to route_to('blog_posts#edit', id: '1') }
  it { expect(patch: '/blog_posts/1').to route_to('blog_posts#update', id: '1') }
  it { expect(delete: '/blog_posts/1').to route_to('blog_posts#destroy', id: '1') }
end
