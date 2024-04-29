class AccountController < ApplicationController
  def index
    @current_user = current_user
  end

  def show
    @current_user = current_user
  end

  def change_password
    @current_user = current_user
  end

  def destroy 
    @current_user = current_user
  end

end
