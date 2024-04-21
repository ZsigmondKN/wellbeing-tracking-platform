require 'rails_helper'

RSpec.describe UsersController, type: :controller do
  let(:valid_attributes) do
    { email: 'test@example.com', password: 'password', company_code: '123', department: 'IT' }
  end

  describe "GET #new" do
    it "assigns a new user as @user" do
      get :new
      expect(assigns(:user)).to be_a_new(User)
    end
  end

  describe "POST #create" do
    context "with valid params" do
      it "creates a new User" do
        expect {
          post :create, params: { user: valid_attributes }
        }.to change(User, :count).by(1)
      end

      it "redirects to the login path" do
        post :create, params: { user: valid_attributes }
        expect(response).to redirect_to(backtologin_path)
      end
    end

    context "with invalid params" do
      it "does not create a new User and re-renders the 'register' template" do
        expect {
          post :create, params: { user: { email: nil } }
        }.to change(User, :count).by(0)

        expect(response).to render_template('register')
      end
    end
  end
end