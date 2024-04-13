# spec/requests/privacy_policy_spec.rb

require 'rails_helper'

RSpec.describe "PrivacyPolicy", type: :request do
  describe "GET /privacy_policy" do
    before do
      get "/privacy_policy"
    end

    it "returns http success" do
      expect(response).to have_http_status(:success)
    end

    it "renders the privacy policy template" do
      expect(response).to render_template('privacy_policy/index')
    end

    it "displays the privacy policy title" do
      expect(response.body).to include('Privacy Policy')
    end

    it "displays the table of contents" do
      expect(response.body).to include('TABLE OF CONTENTS')
      expect(response.body).to include('1. WHAT INFORMATION DO WE COLLECT?')
      expect(response.body).to include('2. HOW DO WE PROCESS YOUR INFORMATION?')
      # Add similar checks for the rest of the table of contents
    end

    it "displays the contact information" do
      expect(response.body).to include('Questions or concerns?')
      expect(response.body).to include('contact us using the details given in contact page')
    end

    it "includes the correct links" do
      expect(response.body).to include('https://ec.europa.eu/newsroom/article29/items/612080')
      expect(response.body).to include('https://ico.org.uk/make-a-complaint/data-protection-complaints/data-protection-complaints/')
      expect(response.body).to include('https://www.edoeb.admin.ch/edoeb/en/home.html')
    end

    # Add more tests for other sections of the privacy policy
  end
end