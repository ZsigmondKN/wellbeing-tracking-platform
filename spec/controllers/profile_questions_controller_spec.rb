# spec/controllers/profile_questions_controller_spec.rb

require 'rails_helper'

RSpec.describe ProfileQuestionsController, type: :controller do
  include Devise::Test::ControllerHelpers # Include Devise's test helpers

  let(:user) { create(:user) }

  before do
    sign_in user
  end
  
  let(:valid_attributes) {
    { alcohol: 'yes', care_respon_value: 'high', debt_issues: 'no', disability_type: 'none', drugs: 'no', exercises: 'yes', has_care_respon: 'yes', has_disability: 'no', has_dv: 'no', health_support_needed: 'no', improvement: 'yes', internet: 'yes', manage_finances: 'yes', negative_impact: 'no', neurodiversity: 'no', smokes: 'no', work_stress: 'low', user_id: user.id }
  }

  let(:invalid_attributes) {
    { alcohol: nil, care_respon_value: nil, debt_issues: nil, disability_type: nil, drugs: nil, exercises: nil, has_care_respon: nil, has_disability: nil, has_dv: nil, health_support_needed: nil, improvement: nil, internet: nil, manage_finances: nil, negative_impact: nil, neurodiversity: nil, smokes: nil, work_stress: nil, user_id: nil }
  }

  let(:new_attributes) {
    { alcohol: 'no', care_respon_value: 'low', debt_issues: 'yes', disability_type: 'physical', drugs: 'yes', exercises: 'no', has_care_respon: 'no', has_disability: 'yes', has_dv: 'yes', health_support_needed: 'yes', improvement: 'no', internet: 'no', manage_finances: 'no', negative_impact: 'yes', neurodiversity: 'yes', smokes: 'yes', work_stress: 'high', user_id: user.id }
  }

  describe "GET #index" do
    it "returns a success response" do
      ProfileQuestion.create! valid_attributes
      get :index
      expect(response).to be_successful
    end
  end

  describe "GET #show" do
    it "returns a success response" do
      profile_question = ProfileQuestion.create! valid_attributes
      get :show, params: { id: profile_question.to_param }
      expect(response).to be_successful
    end
  end

  describe "GET #new" do
    it "returns a success response" do
      get :new
      expect(response).to be_successful
    end
  end

  describe "GET #edit" do
    it "returns a success response" do
      profile_question = ProfileQuestion.create! valid_attributes
      get :edit, params: { id: profile_question.to_param }
      expect(response).to be_successful
    end
  end

  describe "POST #create" do
    context "with valid parameters" do
      it "creates a new ProfileQuestion" do
        expect {
          post :create, params: { profile_question: valid_attributes }
        }.to change(ProfileQuestion, :count).by(1)
      end

      it "redirects to the created profile_question" do
        post :create, params: { profile_question: valid_attributes }
        expect(response).to redirect_to(ProfileQuestion.last)
      end
    end

    context "with invalid parameters" do
      it "does not create a new ProfileQuestion" do
        expect {
          post :create, params: { profile_question: invalid_attributes }
        }.to change(ProfileQuestion, :count).by(0)
      end

      it "renders a successful response (i.e. to display the 'new' template)" do
        post :create, params: { profile_question: invalid_attributes }
        expect(response.status).to eq(422)
      end
    end
  end

  describe "PUT #update" do
    context "with valid parameters" do
      let(:new_attributes) {
        { alcohol: 'no', care_respon_value: 'high', debt_issues: 'yes', disability_type: 'none', drugs: 'no', exercises: 'no', has_care_respon: 'yes', has_disability: 'no', has_dv: 'no', health_support_needed: 'yes', improvement: 'yes', internet: 'yes', manage_finances: 'yes', negative_impact: 'no', neurodiversity: 'no', smokes: 'no', work_stress: 'low', user_id: user.id }
      }

      it "updates the requested profile_question" do
        profile_question = ProfileQuestion.create! valid_attributes
        put :update, params: { id: profile_question.to_param, profile_question: new_attributes }
        profile_question.reload
        # Add expectations for the updated attributes here
      end

      it "redirects to the profile_question" do
        profile_question = ProfileQuestion.create! valid_attributes
        put :update, params: { id: profile_question.to_param, profile_question: new_attributes }
        profile_question.reload
        expect(response).to redirect_to(profile_question)
      end
    end

    context "with invalid parameters" do
      it "renders a successful response (i.e. to display the 'edit' template)" do
        profile_question = ProfileQuestion.create! valid_attributes
        put :update, params: { id: profile_question.to_param, profile_question: invalid_attributes }
        expect(response.status).to eq(422)
      end
    end
  end

  describe "DELETE #destroy" do
    it "destroys the requested profile_question" do
      profile_question = ProfileQuestion.create! valid_attributes
      expect {
        delete :destroy, params: { id: profile_question.to_param }
      }.to change(ProfileQuestion, :count).by(-1)
    end

    it "redirects to the profile_questions list" do
      profile_question = ProfileQuestion.create! valid_attributes
      delete :destroy, params: { id: profile_question.to_param }
      expect(response).to redirect_to(profile_questions_url(host: 'test.host'))
    end
  end
end