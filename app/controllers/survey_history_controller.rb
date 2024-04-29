class SurveyHistoryController < ApplicationController
    # GET All the surveys
    def index
        # Getting all the employees
        @employees = User.where(company_code: current_user.company_code)
        # Getting the journeys
        @journey_surveys = JourneySurvey.joins(:user).where(users: { company_code: current_user.company_code })
        # Getting the wellbeings
        @wellbeings = WellbeingSurvey.joins(:user).where(users: { company_code: current_user.company_code })
        # Getting the profiles
        @profiles = ProfileQuestion.all
    end

    def show
    end
end