# spec/controllers/contact_us_controller_spec.rb

require 'rails_helper'

RSpec.describe ContactUsController, type: :controller do
  describe 'GET #index' do
    it 'responds successfully' do
      get :index
      expect(response).to be_successful
    end
  end
end