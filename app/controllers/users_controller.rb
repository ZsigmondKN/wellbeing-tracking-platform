class UsersController < ApplicationController
  def new
    @user = User.new
    render 'register'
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

  def update
    @user = User.find(params[:id])
    if @user.update(user_params)
      redirect_to account_index_path, notice: "You have updated your account."
    else
      render "pages/home" , status: :unprocessable_entity
      flash[:alert] = "Cannot edit account."
    end
  end


  def destroy
    session[:user_id]
    @user = User.find(params[:id])
    @user.destroy
    redirect_to users_url
  end

  private

  def user_params
    params.require(:user).permit(:email, :password, :password_confirmation, :company_code, :department)
  end

  def password_params
    params.require(:user).permit(:password, :password_confirmation)
  end
end
