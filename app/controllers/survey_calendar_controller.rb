class SurveyCalendarController < ApplicationController
  before_action :check_user!

  def check_user!
    unless current_user&.user?
      redirect_to root_path, alert: 'You are not authorized to access this page.'
    end
  end
end
