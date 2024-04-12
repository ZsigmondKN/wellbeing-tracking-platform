# spec/requests/privacy_policy_spec.rb

require 'rails_helper'

RSpec.describe "PrivacyPolicy", type: :request do
  describe "GET /privacy_policy" do
    it "returns http success" do
      get "/privacy_policy"
      expect(response).to have_http_status(:success)
    end

    it "renders the privacy policy template" do
      get "/privacy_policy"
      expect(response).to render_template('privacy_policy/index')
    end

    it "contains the privacy policy content" do
      get "/privacy_policy"
      expect(response.body).to include("Privacy Policy")
    end
  end
end