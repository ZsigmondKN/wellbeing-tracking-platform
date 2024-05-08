require 'rails_helper'

RSpec.describe EmployeesListController, type: :controller do
  let(:manager) { create(:user, role: :manager) }
  let(:employee) { create(:user, role: :user, company_code: manager.company_code) }

  before do
    sign_in manager
  end

  describe "GET #index" do
    context "when user is not logged in" do
      it "redirects to employees list with an alert" do
        sign_out :user  # This will make current_user nil
        get :index
        expect(response).to redirect_to(employees_list_index_path)
        expect(flash[:alert]).to eq "Access denied."
      end
    end

    it "returns a success response and assigns @employees" do
      get :index
      expect(response).to be_successful
      expect(assigns(:employees)).to match_array([employee])
    end
  end

  describe "GET #show" do
    context "when employee does not belong to the same company as the current user" do
      it "redirects to employees list with an alert" do
        # Create a user that belongs to a different company
        other_user = create(:user, email: 'other@example.com', password: 'password', company_code: 'other', role: 'user')
      
        get :show, params: { id: other_user.id }
        expect(response).to redirect_to(employees_list_index_path)
        expect(flash[:alert]).to eq "Access denied."
      end
    end

    context "when employee is a manager or admin" do
      it "redirects to employees list with an alert" do
        # Create a user that is a manager
        other_manager = create(:user, email: 'manager@example.com', password: 'password', company_code: manager.company_code, role: 'manager')
      
        get :show, params: { id: other_manager.id }
        expect(response).to redirect_to(employees_list_index_path)
        expect(flash[:alert]).to eq "Access denied."
      end
    end

    it "returns a success response and assigns @employee" do
      get :show, params: { id: employee.id }
      expect(response).to be_successful
      expect(assigns(:employee)).to eq(employee)
    end
  end

  describe "GET #new" do
    it "returns a success response and assigns @employee" do
      get :new
      expect(response).to be_successful
      expect(assigns(:employee)).to be_a_new(User)
    end
  end

  describe "POST #create" do
    context "with valid parameters" do
      it "creates a new employee and redirects to the index" do
        expect {
          post :create, params: { user: attributes_for(:user).slice(:email, :password, :company_code, :department, :role) }
        }.to change(User, :count).by(1)

        expect(response).to redirect_to(employees_list_index_path)
      end
    end

    context "with invalid parameters" do
      it "does not create a new employee and re-renders the 'new' template" do
        expect {
          post :create, params: { user: attributes_for(:user).slice(:password, :company_code, :department, :role) }
        }.not_to change(User, :count)

        expect(response).to render_template(:new)
      end
    end
  end

  describe "DELETE #destroy" do
    context "when destroy operation fails" do
      it "sets an alert flash message" do
        # Make the destroy operation fail
        allow_any_instance_of(User).to receive(:destroy).and_return(false)

        delete :destroy, params: { id: employee.id }
        expect(flash[:alert]).to eq "Error removing employee."
      end
    end

    it "destroys the requested employee and redirects to the index" do
      employee_to_delete = create(:user, role: :user, company_code: manager.company_code)

      expect {
        delete :destroy, params: { id: employee_to_delete.id }
      }.to change(User, :count).by(-1)

      expect(response).to redirect_to(employees_list_index_path)
    end
  end
end