class SurveyHistoryController < ApplicationController
    # GET All the surveys
    def index
        # Getting the journey
        @journey_surveys = JourneySurvey.order(params[:sort])
        # Getting the wellbeing
        @wellbeings = WellbeingSurvey.all
        # Getting the profiles
        @profiles = ProfileQuestion.all
        @users = User.where(company_code: current_user.company_code)
    end

    def show
    end
end