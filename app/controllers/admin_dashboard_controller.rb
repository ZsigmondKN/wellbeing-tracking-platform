class AdminDashboardController < ApplicationController
  before_action :check_admin!

  def check_admin!
    unless current_user&.admin?
      redirect_to root_path, alert: 'You are not authorized to access this page.'
    end
  end
end
