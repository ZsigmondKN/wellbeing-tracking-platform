class ClientsController < ApplicationController
  before_action :set_clients, only: %i[ show edit update destroy ]
  before_action :check_admin!, except: %i[index new]

  def index
    @clients = Client.all
  end

  def show
    @manager = User.find_by(company_code: @client.company_code, role: 1)
  end

  def new
    @client = Client.new
    @client.build_user
  end

  def edit
  end

  def create
    @client = Client.new(client_params)
    @manager = User.find_by(company_code: @client.company_code, role: 2)

    if @client.valid?
      @client.save
      redirect_to @client, notice: 'Client was created.'
    else
      render :new
    end
  end

  def update
    @client = Client.find(params[:id])
    @user = User.find_by(company_code: client_params[:company_code])

    if @user && @client.update(client_params)
      redirect_to @client, notice: "Client was successfully updated."
    else
      render :edit
    end
  end

  def destroy
    @client.destroy
    redirect_to clients_path, notice: "Client was successfully deleted.", status: :see_other
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_clients
    @client = Client.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    redirect_to clients_path, alert: "Client doesn't exist."
  end

  # Only allow a list of trusted parameters through.
  def client_params
    params.require(:client).permit(:company_name, :company_code, :user_id, user_attributes: [:id, :email, :password, :company_code])
  end

  def check_admin!
    unless current_user&.admin?
      redirect_to root_path, alert: 'You are not authorized to access this page.'
    end
  end

end
