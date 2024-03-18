class WellbeingSurveysController < ApplicationController

    # GET /wellbeing_surveys
    def new
        @wellbeing_survey = WellbeingSurvey.new
    end

    # GET /wellbeing_surveys
    def index
        redirect_to new_wellbeing_survey_path
    end

    # POST /wellbeing_surveys
    def create
        @wellbeing_survey = WellbeingSurvey.new(wellbeing_survey_params)
        if @wellbeing_survey.save
            redirect_to root_path, notice: "Wellbeing Survey was successfully saved."
        else
            render :new, status: :unprocessable_entity
        end
    end

    private

    # Required params
    def wellbeing_survey_params
        params.require(:wellbeing_survey).permit(:optimism, :useful, :relaxed, :problems, :thinking, :closeness, :decisiveness)
    end
end