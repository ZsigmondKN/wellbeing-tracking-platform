class ManagerDashboardController < ApplicationController
  before_action :authenticate_user!
  before_action :check_manager!

  def index
    @title_journey = ["Confidence", "Wellbeing", "Relationship", "Financial", "Stress", "Alcohol", "Exercise"]
    @title_wellbeing = ["Optimism", "Useful", "Relaxed", "Problems", "Thinking", "Closeness", "Decisiveness"]
    @journey_data = @title_journey.map { |goal| { name: goal, data: JourneySurvey.group_by_day(:created_at).average(goal) } }
    @wellbeing_data = @title_wellbeing.map { |titlew| { name: titlew, data: WellbeingSurvey.group_by_day(:created_at).average(titlew) } }
  end

  def check_manager!
    unless current_user&.manager?
      redirect_to root_path, alert: 'You are not authorized to access this page.'
    end
  end
end
