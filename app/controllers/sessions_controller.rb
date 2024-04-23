class SessionsController < ApplicationController
  def new
  end

  def create
    user = User.find_by(email: params[:session][:email])
    if user&.valid_password?(params[:session][:password])
      #0 = admin, 1 = manager, 2 = user
      case user.role
      when "admin"
        redirect_to admin_dashboard_path
      when "manager"
        redirect_to manager_dashboard_path
      else
        redirect_to employee_dashboard_path, notice: "Logged in!"
      end
    else
      flash.now[:alert] = "Invalid email or password"
      render 'login'
    end
  end

  def destroy
    redirect_to root_url, notice: "Logged out!", allow_other_host: true
  end

end
