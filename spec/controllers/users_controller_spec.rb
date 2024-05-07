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

  describe 'PUT #update' do
    let(:user) { User.create!(valid_attributes)}

    before do
      sign_in user
    end

    context 'with valid attributes' do
      let(:new_attributes) { { email: 'new_email@example.com' } }

      it 'updates the user' do
        put :update, params: { id: user.id, user: new_attributes }
        user.reload
        expect(user.email).to eq('new_email@example.com')
      end

      it 'redirects to the account_index_path' do
        put :update, params: { id: user.id, user: new_attributes }
        expect(response).to redirect_to(account_index_path)
      end
    end

    context 'with invalid attributes' do
      let(:new_attributes) { { email: '' } } # invalid email

      it 'does not update the user' do
        put :update, params: { id: user.id, user: new_attributes }
        user.reload
        expect(user.email).not_to eq('')
      end

      it 're-renders the "pages/home" template' do
        put :update, params: { id: user.id, user: new_attributes }
        expect(response).to render_template('pages/home')
      end
    end
  end

  describe 'DELETE #destroy' do
    let(:user) { User.create!(valid_attributes) }
    let(:user_to_delete) { User.create!(valid_attributes.merge(email: 'another_email@example.com')) }

    before do
      sign_in user
      session[:user_id] = user.id
    end

    it 'destroys the requested user' do
      user_to_delete = User.create!(valid_attributes.merge(email: 'another_email@example.com'))
      expect {
        delete :destroy, params: { id: user_to_delete.to_param }
      }.to change(User, :count).by(-1)
    end

    it 'redirects to the users list' do
      delete :destroy, params: { id: user_to_delete.id }
      expect(response).to redirect_to(users_path)
    end
  end
end