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

  describe "PUT #update" do
    context "with valid params" do
      let(:new_attributes) { { company_name: 'New Company' } }

      it "assigns the requested client as @client" do
        user = User.create!(email: 'test@example.com', password: 'password')
        client = Client.create!(company_name: 'Test Company', user: user)
        put :update, params: { id: client.to_param, client: new_attributes }
        expect(assigns(:client)).to eq(client)
      end
    end

    context "with invalid params" do
      it "assigns the client as @client" do
        user = User.create!(email: 'test@example.com', password: 'password')
        client = Client.create!(company_name: 'Test Company', user: user)
        put :update, params: { id: client.to_param, client: { company_name: nil } }
        expect(assigns(:client)).to eq(client)
      end
    end
  end
end