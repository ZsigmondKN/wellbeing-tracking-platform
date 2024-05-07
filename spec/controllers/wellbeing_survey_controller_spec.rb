require 'rails_helper'

RSpec.describe WellbeingSurveysController, type: :controller do
  let(:valid_attributes) do
    { optimism: 3, useful: 3, relaxed: 3, problems: 3, thinking: 3, closeness: 3, decisiveness: 3 }
  end

  describe 'GET #index' do
    it 'responds successfully' do
      user = User.create!(email: 'test@example.com', password: 'password') # Create a user
      sign_in user # Sign in the user

      get :index
      expect(response).to be_successful
    end
  end

  describe "GET #new" do
    it "assigns a new wellbeing_survey as @wellbeing_survey" do
      user = User.create!(email: 'test@example.com', password: 'password') # Create a user
      sign_in user # Sign in the user

      get :new
      expect(assigns(:wellbeing_survey)).to be_a_new(WellbeingSurvey)
    end
  end

  describe "POST #create" do
    context "with invalid parameters" do
      it "re-renders the 'new' template" do
        user = User.create!(email: 'test@example.com', password: 'password') # Create a user
        sign_in user # Sign in the user

        post :create, params: { wellbeing_survey: { optimism: nil } } # Pass invalid parameters
        expect(response).to render_template(:new)
      end
    end

    context "with valid params" do
      it "creates a new WellbeingSurvey" do
        user = User.create!(email: 'test@example.com', password: 'password') # Create a user
        sign_in user # Sign in the user
  
        expect {
          post :create, params: { wellbeing_survey: valid_attributes }
        }.to change(WellbeingSurvey, :count).by(1)
      end
  
      it "redirects to the root path" do
        user = User.create!(email: 'test@example.com', password: 'password') # Create a user
        sign_in user # Sign in the user
  
        post :create, params: { wellbeing_survey: valid_attributes }
        expect(response).to redirect_to(root_path)
      end
    end

    context "with invalid params" do
      it "does not create a new WellbeingSurvey and re-renders the 'new' template" do
        user = User.create!(email: 'test@example.com', password: 'password') # Create a user
        sign_in user # Sign in the user
    
        expect {
          post :create, params: { wellbeing_survey: { optimism: nil } }
        }.to change(WellbeingSurvey, :count).by(0)
    
        expect(response).to render_template(:new)
        expect(response.status).to eq(422)
      end
    end
  end
end