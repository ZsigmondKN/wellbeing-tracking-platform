class SessionsController < ApplicationController
  def new
  end

  def create
    user = User.find_by(email: params[:session][:email])
    if user&.authenticate(params[:session][:password])

      redirect_to home_index_path, notice: "Logged in!"
    else
      flash.now[:alert] = "Invalid email or password"
      render 'login'
    end
  end

  def destroy

    redirect_to root_url, notice: "Logged out!"
  end
end
