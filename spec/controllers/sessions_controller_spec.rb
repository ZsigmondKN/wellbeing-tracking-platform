# spec/controllers/sessions_controller_spec.rb

require 'rails_helper'

RSpec.describe SessionsController, type: :controller do
  let(:admin) { User.create!(email: 'admin@example.com', password: 'password', role: 'admin') }
  let(:manager) { User.create!(email: 'manager@example.com', password: 'password', role: 'manager') }
  let(:user) { User.create!(email: 'user@example.com', password: 'password', role: 'user') }

  describe "POST #create" do
    context "with valid credentials" do
      it "redirects to the admin dashboard when the user is an admin" do
        post :create, params: { session: { email: admin.email, password: admin.password } }
        expect(response).to redirect_to(admin_dashboard_path)
      end

      it "redirects to the manager dashboard when the user is a manager" do
        post :create, params: { session: { email: manager.email, password: manager.password } }
        expect(response).to redirect_to(manager_dashboard_path)
      end

      it "redirects to the home path when the user is a regular user" do
        post :create, params: { session: { email: user.email, password: user.password } }
        expect(response).to redirect_to(employee_dashboard_path)
      end
    end

    context "with invalid credentials" do
      it "re-renders the login template with an error message" do
        post :create, params: { session: { email: user.email, password: 'wrong_password' } }
        expect(response).to render_template('login')
        expect(flash[:alert]).to eq("Invalid email or password")
      end
    end
  end

  describe "DELETE #destroy" do
    it "redirects to the root url with a notice" do
      sign_in user
      delete :destroy
      expect(response).to redirect_to(root_path)
      expect(flash[:notice]).to eq("Logged out!")
    end
  end
end