class AccountController < ApplicationController
  def index
    @current_user = current_user
  end

  def edit
    @current_user = current_user
  end

  def change_password
    @current_user = current_user
  end
end
