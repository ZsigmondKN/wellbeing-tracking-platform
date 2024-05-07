# spec/controllers/employee_dashboard_controller_spec.rb

require 'rails_helper'

RSpec.describe EmployeeDashboardController, type: :controller do
  let(:user) { create(:user) }
  let!(:wellbeing_surveys) { create_list(:wellbeing_survey, 3, user: user, optimism: [1, 2, 3].sample) }

  before do
    sign_in user
  end

  describe 'GET #index' do
    before do
      get :index
    end

    it 'responds successfully' do
      user = User.create!(email: 'test@example.com', password: 'password') # Create a user
      sign_in user # Sign in the user

      get :index
      expect(response).to be_successful
    end
  end

  describe 'GET #update_chart' do
    before do
      post :update_chart, params: { attribute: 'optimism' }
    end

    it 'assigns the wellbeing surveys of the current user to @user_surveys' do
      expect(assigns(:user_surveys)).to eq(wellbeing_surveys)
    end

    it 'assigns the correct data to @chart_data' do
      chart_data = WellbeingSurvey.where(user_id: user.id).group_by_day(:created_at).average('optimism')
      expect(assigns(:chart_data)).to eq(chart_data)
    end
  end
end