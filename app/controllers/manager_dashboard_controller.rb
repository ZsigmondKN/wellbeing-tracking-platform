class ManagerDashboardController < ApplicationController
    before_action :authenticate_user!
    def index
        if current_user.nil?
            redirect_to employees_list_index_path, alert: "Access denied."
        else
            #Get Relevant Data for the 3 graphs
            @employees = User.where(company_code: current_user.company_code).where.not(role: ['manager', 'admin'])
            @surveywb_data = {}
            @surveyj_data = {}

            #For counting how many surveys taken on a day
            all_employees_wb_count = WellbeingSurvey.where(user_id: @employees.pluck(:id)).group_by_day(:created_at).count
            @surveywb_data = all_employees_wb_count
            all_employees_j_count = WellbeingSurvey.where(user_id: @employees.pluck(:id)).group_by_day(:created_at).count
            @surveyj_data = all_employees_j_count

            #For calculating average attribute per week
            selected_attribute = params[:selected_attribute]
            if selected_attribute.present?
                @average_data = WellbeingSurvey.where(user_id: @employees.pluck(:id)).group_by_week(:created_at).average(selected_attribute)
            end

        end
    end
end
