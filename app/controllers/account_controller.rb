class AccountController < ApplicationController

  before_action :set_current_user

  def index
  end

  def show
  end

  def change_password
  end

  def destroy 
  end

  private

  def set_current_user
    @current_user = current_user
  end

end
