class WellbeingSurveysController < ApplicationController

  before_action :check_user!
  before_action :authenticate_user!

  # GET /wellbeing_surveys
  def new
    @wellbeing_survey = WellbeingSurvey.new
  end

    # GET /wellbeing_surveys
    def index
        @user_surveys = current_user.wellbeing_surveys if current_user.present?
        @title_wellbeing = ["Optimism", "Useful", "Relaxed", "Problems", "Thinking", "Closeness", "Decisiveness"]

        @wellbeing_surveys = current_user.wellbeing_surveys
        @wellbeing_data = @title_wellbeing.map {|goal| { name: goal, data: WellbeingSurvey.where(user_id: current_user.id).group_by_day(:created_at).average(goal)}}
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

    #Used in the index for wb surveys. Needed to change attributes for graph
    def update_chart
        attribute = params[:attribute]
        @chart_data = WellbeingSurvey.where(user_id: current_user.id).group_by_day(:created_at).average(attribute)
        @user_surveys = current_user.wellbeing_surveys if current_user.present?
        render :index
    end

  private

  # Required params
  def wellbeing_survey_params
    params.require(:wellbeing_survey).permit(:user_id, :optimism, :useful, :relaxed, :problems, :thinking, :closeness, :decisiveness)
  end

  def check_user!
    unless current_user.present?
      redirect_to root_path, alert: 'You are not authorized to access this page.'
    end
  end
end