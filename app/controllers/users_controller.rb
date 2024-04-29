class UsersController < ApplicationController
  def new
    @user = User.new
    render 'register'
  end

  def edit
    @user = User.find(params[:id])
  end

  def create
    @user = User.new(user_params)
    if @user.save

      session[:user_id] = @user.id
      redirect_to backtologin_path, notice: 'Registered successfully.'
    else

      render 'register'
    end
  end

  private

  def user_params
    params.require(:user).permit(:email, :password, :company_code, :department)
  end
end
