class SurveyHistoryController < ApplicationController
    # GET All the surveys
    def index
        if current_user.admin?
            number = params[:manager_code].to_i
            # Getting all the employees
            @employees = User.where(company_code: params[:manager_code])
            # Getting the journeys
            @journey_surveys = JourneySurvey.joins(:user).where(users: { company_code: params[:manager_code] })
            # Getting the wellbeings
            @wellbeings = WellbeingSurvey.joins(:user).where(users: { company_code: params[:manager_code] })
            # Getting the profiles
            @profiles = ProfileQuestion.all
        else
            # Getting all the employees
            @employees = User.where(company_code: current_user.company_code)
            # Getting the journeys
            @journey_surveys = JourneySurvey.joins(:user).where(users: { company_code: current_user.company_code })
            # Getting the wellbeings
            @wellbeings = WellbeingSurvey.joins(:user).where(users: { company_code: current_user.company_code })
            # Getting the profiles
            @profiles = ProfileQuestion.all
        end

    end
      

    def show
    end
end