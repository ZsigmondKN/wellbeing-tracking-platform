require 'rails_helper'

RSpec.describe AdminStatisticsController, type: :controller do
  describe "GET #index" do
    let(:user) { create(:user, role: 'admin') } # Assumes you have a User factory defined

    before do
      sign_in user
    end

    it "returns a success response" do
      get :index
      expect(response).to be_successful
    end

    # Add more tests here to verify the data loaded into the instance variables
  end
end