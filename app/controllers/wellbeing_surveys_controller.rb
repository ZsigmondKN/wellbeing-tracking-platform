class WellbeingSurveysController < ApplicationController
    
    before_action :authenticate_user!

    # GET /wellbeing_surveys
    def new
        @wellbeing_survey = WellbeingSurvey.new
    end

    # GET /wellbeing_surveys
    def index
        @user_surveys = current_user.wellbeing_surveys
    end
    

    # POST /wellbeing_surveys
    def create
        @wellbeing_survey = WellbeingSurvey.new(wellbeing_survey_params)
        @wellbeing_survey.user_id = current_user.id
        if @wellbeing_survey.save
            redirect_to root_path, notice: "Wellbeing Survey was successfully saved."
        else
            render :new, status: :unprocessable_entity
        end
    end

    private

    # Required params
    def wellbeing_survey_params
        params.require(:wellbeing_survey).permit(:user_id, :optimism, :useful, :relaxed, :problems, :thinking, :closeness, :decisiveness)
    end
end