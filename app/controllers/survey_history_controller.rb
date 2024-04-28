class SurveyHistoryController < ApplicationController
    # GET All the surveys
    def index
        # Getting the journey
        @journey_surveys = JourneySurvey.all
        # Getting the wellbeing
        # @wellbeing = Wellbeing_Surveys.all
    end
    def show
    end
end