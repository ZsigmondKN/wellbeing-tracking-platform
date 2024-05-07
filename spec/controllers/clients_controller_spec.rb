# spec/controllers/clients_controller_spec.rb

require 'rails_helper'

RSpec.describe ClientsController, type: :controller do
  let(:user) { FactoryBot.create(:user) }
  let(:user_attributes) { { id: user.id, email: user.email, password: user.password } }
  let(:valid_attributes) { { company_name: 'Test Company', user_attributes: user_attributes } }

  describe "GET #index" do
    it "assigns all clients as @clients" do
      user = FactoryBot.create(:user)
      valid_attributes = { company_name: 'Test Company', user_attributes: { email: Faker::Internet.unique.email, password: user.password } }
      client = Client.create! valid_attributes
      get :index
      expect(assigns(:clients)).to eq([client])
    end
  end

  describe "GET #show" do
    it "assigns the requested client as @client" do
      user = FactoryBot.create(:user)
      valid_attributes = { company_name: 'Test Company', user_attributes: { email: Faker::Internet.unique.email, password: user.password } }
      client = Client.create! valid_attributes
      get :show, params: { id: client.to_param }
      expect(assigns(:client)).to eq(client)
    end

    context 'when the client does not exist' do
      it 'redirects to the clients index page with an alert' do
        get :show, params: { id: 'nonexistent' }
    
        expect(response).to redirect_to(clients_path)
        expect(flash[:alert]).to eq("Client doesn't exist.")
      end
    end
  end

  describe "GET #new" do
    it "assigns a new client as @client" do
      get :new
      expect(assigns(:client)).to be_a_new(Client)
    end
  end

  describe "GET #edit" do
    it "assigns the requested client as @client" do
      user = FactoryBot.create(:user)
      valid_attributes = { company_name: 'Test Company', user_attributes: { email: Faker::Internet.unique.email, password: user.password } }
      client = Client.create! valid_attributes
      get :edit, params: { id: client.to_param }
      expect(assigns(:client)).to eq(client)
    end
  end

  describe "DELETE #destroy" do
    context 'when the client exists' do
      it 'deletes the client and redirects to the clients index page with a notice' do
        user = FactoryBot.create(:user)
        valid_attributes = { company_name: 'Test Company', user_attributes: { email: Faker::Internet.unique.email, password: user.password } }
        client = Client.create! valid_attributes

        expect {
          delete :destroy, params: { id: client.id }
        }.to change(Client, :count).by(-1)

        expect(response).to redirect_to(clients_path)
        expect(flash[:notice]).to eq("Client was successfully deleted.")
      end
    end
  end

  describe "POST #create" do
    context "with valid params" do
      it "creates a new Client" do
        user = FactoryBot.create(:user)
        valid_attributes = { company_name: 'Test Company', user_attributes: { email: Faker::Internet.unique.email, password: user.password } }
        expect {
          post :create, params: { client: valid_attributes }
        }.to change(Client, :count).by(1)
      end

      it "assigns a newly created client as @client" do
        user = FactoryBot.create(:user)
        valid_attributes = { company_name: 'Test Company', user_attributes: { email: Faker::Internet.unique.email, password: user.password } }
        post :create, params: { client: valid_attributes }
        expect(assigns(:client)).to be_a(Client)
        expect(assigns(:client)).to be_persisted
      end

      it "redirects to the created client" do
        user = FactoryBot.create(:user)
        valid_attributes = { company_name: 'Test Company', user_attributes: { email: Faker::Internet.unique.email, password: user.password } }
        post :create, params: { client: valid_attributes }
        expect(response).to redirect_to(Client.last)
      end
    end

    context "with invalid params" do
      it "assigns a newly created but unsaved client as @client" do
        post :create, params: { client: { company_name: nil } }
        expect(assigns(:client)).to be_a_new(Client)
      end

      it "re-renders the 'new' template" do
        post :create, params: { client: { company_name: nil } }
        expect(response).to render_template("new")
      end
    end
  end

  describe "PUT #update" do
    context "with valid params" do
      let(:new_attributes) { { company_name: 'New Company' } }

      it "updates the requested client" do
        user = User.create!(email: 'test@example.com', password: 'password', company_code: 'test_code')
        client = Client.create!(company_name: 'Test Company', company_code: user.company_code)
      
        new_attributes = { company_name: 'New Company', company_code: user.company_code }
      
        put :update, params: { id: client.to_param, client: new_attributes }
        client.reload
      
        expect(client.company_name).to eq('New Company')
        expect(client.company_code).to eq(user.company_code)
      end

      it "assigns the requested client as @client" do
        user = User.create!(email: 'test@example.com', password: 'password')
        client = Client.create!(company_name: 'Test Company', user: user)
        put :update, params: { id: client.to_param, client: new_attributes }
        expect(assigns(:client)).to eq(client)
      end

      it "redirects to client" do
        user = User.create!(email: 'test@example.com', password: 'password', company_code: 'test_code')
        client = Client.create!(company_name: 'Test Company', company_code: user.company_code)
      
        new_attributes = { 
          company_name: 'New Company', 
          company_code: user.company_code, 
          user_attributes: { id: user.id, email: 'new@example.com', password: 'newpassword' } 
        }
      
        put :update, params: { id: client.to_param, client: new_attributes }
        client.reload
      
        expect(response).to redirect_to(client)
        expect(client.user.reload.email).to eq('new@example.com')
      end
    end

    context "with invalid params" do
      it "assigns the client as @client" do
        user = User.create!(email: 'test@example.com', password: 'password')
        client = Client.create!(company_name: 'Test Company', user: user)
        put :update, params: { id: client.to_param, client: { company_name: nil } }
        expect(assigns(:client)).to eq(client)
      end
    
      it "re-renders the 'edit' template" do
        user = User.create!(email: 'test@example.com', password: 'password')
        client = Client.create!(company_name: 'Test Company', user: user)
        put :update, params: { id: client.to_param, client: { company_name: nil } }
        expect(response).to render_template("edit")
      end
    end
  end
end