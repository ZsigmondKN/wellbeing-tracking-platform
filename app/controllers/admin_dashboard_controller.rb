class AdminDashboardController < ApplicationController
  before_action :check_admin!

  def check_admin!
    unless current_user&.admin?
      redirect_to root_path, alert: 'You are not authorized to access this page.'
    end
  end

  def index
    # Getting all the manager
    @managers = User.where(role: 1)
    @employees = User.where(company_code: current_user.company_code)
    # getting all company
    # Getting the journeys
    @journey_surveys = JourneySurvey.joins(:user).where(users: { company_code: current_user.company_code })
    # Getting the wellbeings
    @wellbeings = WellbeingSurvey.joins(:user).where(users: { company_code: current_user.company_code })
    # Getting the profiles
    @profiles = ProfileQuestion.all
    @clients = Client.all
    @companies = Client.all
    @companies_chart = @clients.map do |client|
      [client.company_name.to_s, User.where(company_code: client.company_code).count]
    end
  end
end
