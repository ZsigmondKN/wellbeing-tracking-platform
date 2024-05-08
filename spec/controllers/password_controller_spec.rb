require 'rails_helper'

RSpec.describe PasswordController, type: :controller do
  let(:user) { create(:user) } # Assumes you have a User factory defined

  before do
    sign_in user
  end

  describe "GET #edit" do
    it "returns a success response" do
      get :edit
      expect(response).to be_successful
    end
  end

  describe "PATCH #update" do
    context "with valid parameters" do
      let(:new_attributes) {
        { password: 'new_password', password_confirmation: 'new_password' }
      }

      it "updates the requested user's password" do
        patch :update, params: { user: new_attributes }
        user.reload
        expect(user.valid_password?('new_password')).to be true
      end

      it "redirects to the login path" do
        patch :update, params: { user: new_attributes }
        expect(response).to redirect_to(login_path)
      end
    end

    # Add more tests here for the case when the parameters are not valid
  end
end