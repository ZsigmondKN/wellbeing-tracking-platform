require 'rails_helper'

RSpec.describe SurveyHistoryController, type: :controller do
  let(:user) { create(:user, role: :admin) } # Create an admin user
  let(:manager_code) { 'test_code' }
  let!(:other_user) { create(:user, company_code: manager_code, role: :user) }

  describe "GET #index" do
    context "when admin is signed in" do
      before do
        sign_in user
      end

      it "returns a success response" do
        get :index
        expect(response).to be_successful
      end

      it "loads the correct resources when admin is signed in" do
        get :index, params: { manager_code: manager_code }
      
        expect(assigns(:employees)).to match_array(User.all)
        expect(assigns(:journey_surveys)).to match_array(JourneySurvey.joins(:user).where(users: { company_code: manager_code }))
        expect(assigns(:wellbeings)).to match_array(WellbeingSurvey.joins(:user).where(users: { company_code: manager_code }))
        expect(assigns(:profiles)).to match_array(ProfileQuestion.all)
      end
    end

    context "when non-admin is signed in" do
      before do
        sign_in other_user
      end

      it "loads the correct resources" do
        get :index

        expect(assigns(:employees)).to match_array(User.where(company_code: other_user.company_code))
        expect(assigns(:journey_surveys)).to match_array(JourneySurvey.joins(:user).where(users: { company_code: other_user.company_code }))
        expect(assigns(:wellbeings)).to match_array(WellbeingSurvey.joins(:user).where(users: { company_code: other_user.company_code }))
        expect(assigns(:profiles)).to match_array(ProfileQuestion.all)
      end
    end
  end
end