# spec/controllers/journey_surveys_controller_spec.rb

require 'rails_helper'

RSpec.describe JourneySurveysController, type: :controller do
  let(:user) { create(:user) } # replace with a valid User instance
  let(:journey_survey) { create(:journey_survey, user: user) } # replace with a valid JourneySurvey instance

  describe 'GET #admin' do
    it 'assigns all journey_survey column names as @journey_surveys' do
      sign_in user
      get :admin
      expect(assigns(:journey_surveys)).to eq(JourneySurvey.column_names)
    end
  end
  
  describe 'GET #new' do
    it 'assigns a new journey_survey as @journey_survey' do
      sign_in user
      get :new
      expect(assigns(:journey_survey)).to be_a_new(JourneySurvey)
    end

    it 'assigns all journey_survey column names as @journey_surveys' do
      sign_in user
      get :new
      expect(assigns(:journey_surveys)).to eq(JourneySurvey.column_names)
    end
  end

  describe 'GET #index' do
    it 'assigns all journey_surveys as @journey_surveys for admin user' do
      sign_in user # assuming you're using Devise for authentication
      user.admin!
      get :index
      expect(assigns(:journey_surveys)).to eq(JourneySurvey.all)
    end

    it 'assigns current user journey_surveys as @journey_surveys for non-admin user' do
      sign_in user
      get :index
      expect(assigns(:journey_surveys)).to eq(user.journey_surveys)
    end
  end

  describe 'GET #show' do
    it 'assigns the requested journey_survey as @journey_survey' do
      get :show, params: { id: journey_survey.to_param }
      expect(assigns(:journey_survey)).to eq(journey_survey)
    end
  end

  describe 'POST #create' do
    context 'with valid params' do
      it 'creates a new JourneySurvey' do
        sign_in user
        expect {
          post :create, params: { journey_survey: attributes_for(:journey_survey) }
        }.to change(JourneySurvey, :count).by(1)
        expect(assigns(:journey_survey)).to be_a(JourneySurvey)
        expect(assigns(:journey_survey)).to be_persisted
      end
    end

    context 'with invalid params' do
      it 'does not create a new JourneySurvey' do
        sign_in user
        expect {
          post :create, params: { journey_survey: attributes_for(:journey_survey, confidence: nil) }
        }.not_to change(JourneySurvey, :count)
      end
    end
  end

  describe 'PATCH #update' do
    context 'with valid params' do
      let(:new_attributes) { { confidence: 5 } } # adjust this to your model's validation

      it 'updates the requested journey_survey' do
        sign_in user
        patch :update, params: { id: journey_survey.to_param, journey_survey: new_attributes }
        journey_survey.reload
        expect(journey_survey.confidence).to eq(5)
      end

      it 'redirects to the journey_survey' do
        sign_in user
        patch :update, params: { id: journey_survey.to_param, journey_survey: new_attributes }
        expect(response).to redirect_to(journey_survey)
      end
    end

    context 'with invalid params' do
      let(:invalid_attributes) { { confidence: nil } } # adjust this to your model's validation
    
      it 'does not update the requested journey_survey' do
        sign_in user
        patch :update, params: { id: journey_survey.to_param, journey_survey: invalid_attributes }
        journey_survey.reload
        expect(journey_survey.confidence).not_to eq(nil)
      end
    
      it 'renders the edit view with unprocessable_entity status' do
        sign_in user
        patch :update, params: { id: journey_survey.to_param, journey_survey: invalid_attributes }
        expect(response).to render_template(:edit)
        expect(response).to have_http_status(:unprocessable_entity)
      end
    end
  end

  describe 'DELETE #destroy' do
    it 'destroys the requested journey_survey' do
      sign_in user
      journey_survey # create journey_survey
      expect {
        delete :destroy, params: { id: journey_survey.to_param }
      }.to change(JourneySurvey, :count).by(-1)
    end

    it 'redirects to the journey_surveys list' do
      sign_in user
      delete :destroy, params: { id: journey_survey.to_param }
      expect(response).to redirect_to(journey_surveys_path)
    end
  end
end