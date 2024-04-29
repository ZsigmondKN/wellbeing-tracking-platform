class EmployeesListController < ApplicationController
    # GET All the employees
    def index
        # Getting all the employees under the same company code as the current manager
        # and excluding the manager and admin roles
        @employees = User.where(company_code: current_user.company_code).where.not(role: ['manager', 'admin'])
    end

    def show
        # Get a specific employee details
        @employee = User.find(params[:id])
        
        # Ensure the employee belongs to the same company as the manager
        # and the employee is not a manager or admin
        if @employee.company_code != current_user.company_code || ['manager', 'admin'].include?(@employee.role)
            redirect_to employees_list_path, alert: "Access denied."
        end
    end
end