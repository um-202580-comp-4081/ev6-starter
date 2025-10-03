# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'Devise routing', type: :routing do
  it { expect(get: '/users/sign_in').to route_to('devise/sessions#new') }
  it { expect(post: '/users/sign_in').to route_to('devise/sessions#create') }
  it { expect(delete: '/users/sign_out').to route_to('devise/sessions#destroy') }

  it { expect(get: '/users/sign_up').to route_to('devise/registrations#new') }
  it { expect(post: '/users').to route_to('devise/registrations#create') }
end
