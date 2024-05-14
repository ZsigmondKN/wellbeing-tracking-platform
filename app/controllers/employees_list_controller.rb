class EmployeesListController < ApplicationController
  before_action :check_manager!
  # GET All the employees
  def index
    if current_user.nil?
      redirect_to employees_list_index_path, alert: "Access denied."
    else
      # Getting all the employees under the same company code as the current manager
      # and excluding the manager and admin roles
      @employees = User.where(company_code: current_user.company_code).where.not(role: ['manager', 'admin'])
    end
  end

  def show
    # Get a specific employee details
    @employee = User.find(params[:id])

    # Ensure the employee belongs to the same company as the manager
    # and the employee is not a manager or admin
    if @employee.company_code != current_user.company_code || ['manager', 'admin'].include?(@employee.role)
      redirect_to employees_list_index_path, alert: "Access denied."
    end
  end

  def new
    # Create a new employee
    @employee = User.new
    @manager = current_user
  end

  def create
    # Create a new employee
    @manager = current_user
    @employee = User.new(user_params)
    if @employee.save
      redirect_to employees_list_index_path, notice: "Employee added successfully."
    else
      render :new
    end
  end

  def destroy
    # Delete an employee
    @employee = User.find(params[:id])
    if @employee.destroy
      flash[:notice] = "Employee deleted successfully."
    else
      flash[:alert] = "Error removing employee."
    end
    redirect_to employees_list_index_path
  end

  private

  def user_params
    # Permitting the required parameters
    params.require(:user).permit(:email, :password, :company_code, :department, :role)
  end

  def check_manager!
    unless current_user&.manager?
      redirect_to root_path, alert: 'You are not authorized to access this page.'
    end
  end

end