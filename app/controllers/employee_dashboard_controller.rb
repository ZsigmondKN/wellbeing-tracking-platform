class EmployeeDashboardController < ApplicationController
  before_action :authenticate_user!
  before_action :check_user!

  def index
    @journey_surveys = current_user.journey_surveys
    @latest_journey = @journey_surveys.last(2)
    @title_journey = ["Confidence", "Wellbeing", "Relationship", "Financial", "Stress", "Alcohol", "Exercise"]
    @title_wellbeing = ["Optimism", "Useful", "Relaxed", "Problems", "Thinking", "Closeness", "Decisiveness"]
    @journey_data = @title_journey.map { |goal| { name: goal, data: JourneySurvey.where(user_id: current_user.id).group_by_hour(:created_at).average(goal) } }
    @wellbeing_data = @title_wellbeing.map { |titlew| { name: titlew, data: WellbeingSurvey.where(user_id: current_user.id).group_by_hour(:created_at).average(titlew) } }

  end

  def update_chart
    attribute = params[:attribute]
    @chart_data = WellbeingSurvey.where(user_id: current_user.id).group_by_day(:created_at).average(:optimism)
    @user_surveys = current_user.wellbeing_surveys if current_user.present?
    render :index
  end

  def check_user!
    unless current_user&.user?
      redirect_to root_path, alert: "Access denied."
    end
  end

end
