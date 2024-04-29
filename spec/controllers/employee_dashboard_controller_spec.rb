# spec/controllers/employee_dashboard_controller_spec.rb

require 'rails_helper'

RSpec.describe EmployeeDashboardController, type: :controller do
  describe 'GET #index' do
    it 'responds successfully' do
      get :index
      expect(response).to be_successful
    end
  end
end