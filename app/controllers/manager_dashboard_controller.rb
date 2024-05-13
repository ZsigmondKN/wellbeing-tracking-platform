class ManagerDashboardController < ApplicationController
  before_action :check_manager!

  def check_manager!
    unless current_user&.manager?
      redirect_to root_path, alert: 'You are not authorized to access this page.'
    end
  end
end
