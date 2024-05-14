class AdminStatisticsController < ApplicationController
  before_action :check_admin!

  def index
    # Getting all the manager
    @managers = User.where(role: 1)
    @employees = User.where(company_code: current_user.company_code)
    # Getting the journeys
    @journey_surveys = JourneySurvey.joins(:user).where(users: { company_code: current_user.company_code })
    # Getting the wellbeings
    @wellbeings = WellbeingSurvey.joins(:user).where(users: { company_code: current_user.company_code })
    # Getting the profiles
    @profiles = ProfileQuestion.all
    @clients = Client.all
    @companies = Client.all
  end

  def check_admin!
    unless current_user&.admin?
      redirect_to root_path, alert: 'You are not authorized to access this page.'
    end
  end
end
