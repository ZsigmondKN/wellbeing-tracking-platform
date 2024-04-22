require 'rails_helper'

RSpec.describe WellbeingSurveysController, type: :controller do
  let(:valid_attributes) do
    { optimism: 3, useful: 3, relaxed: 3, problems: 3, thinking: 3, closeness: 3, decisiveness: 3 }
  end

  describe 'GET #index' do
    it 'redirects to new wellbeing survey path' do
      get :index
      expect(response).to redirect_to(new_wellbeing_survey_path)
    end
  end

  describe "GET #new" do
    it "assigns a new wellbeing_survey as @wellbeing_survey" do
      get :new
      expect(assigns(:wellbeing_survey)).to be_a_new(WellbeingSurvey)
    end
  end

  describe "POST #create" do
    context "with invalid parameters" do
      it "re-renders the 'new' template" do
        post :create, params: { wellbeing_survey: { optimism: nil } }
        expect(response).to render_template(:new)
        expect(response).to have_http_status(:unprocessable_entity)
      end
    end

    context "with valid params" do
      it "creates a new WellbeingSurvey" do
        expect {
          post :create, params: { wellbeing_survey: valid_attributes }
        }.to change(WellbeingSurvey, :count).by(1)
      end

      it "redirects to the root path" do
        post :create, params: { wellbeing_survey: valid_attributes }
        expect(response).to redirect_to(root_path)
      end
    end

    context "with invalid params" do
      it "does not create a new WellbeingSurvey and re-renders the 'new' template" do
        expect {
          post :create, params: { wellbeing_survey: { optimism: nil } }
        }.to change(WellbeingSurvey, :count).by(0)

        expect(response).to render_template(:new)
        expect(response.status).to eq(422)
      end
    end
  end
end