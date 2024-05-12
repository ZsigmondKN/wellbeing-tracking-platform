class PasswordController < ApplicationController

  def edit
    @current_user = current_user
  end

  def update
    @current_user = current_user

    if current_user.update(password_params)
      redirect_to login_path, notice: "You have updated your password."
    end
  end

  private

  def password_params
    params.require(:user).permit(:password, :password_confirmation)
  end
end
