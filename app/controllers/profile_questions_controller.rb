class ProfileQuestionsController < ApplicationController
  before_action :set_profile_question, only: %i[ show edit update destroy ]
  before_action :check_user!

  # GET /profile_questions
  def index
    @profile_questions = ProfileQuestion.all
  end

  # GET /profile_questions/1
  def show
  end

  # GET /profile_questions/new
  def new
    @profile_question = ProfileQuestion.new
  end

  # GET /profile_questions/1/edit
  def edit
  end

  # POST /profile_questions
  def create
    @profile_question = current_user.profile_questions.new(profile_question_params)

    if @profile_question.save
      redirect_to @profile_question, notice: "Profile question was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /profile_questions/1
  def update
    if @profile_question.update(profile_question_params)
      redirect_to @profile_question, notice: "Profile question was successfully updated.", status: :see_other
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /profile_questions/1
  def destroy
    @profile_question.destroy
    redirect_to profile_questions_url, notice: "Profile question was successfully destroyed.", status: :see_other
  end

  private

  # Use callbacks to share common setup or constraints between actions.
  def set_profile_question
    @profile_question = ProfileQuestion.find(params[:id])
  end

  # Only allow a list of trusted parameters through.
  def profile_question_params
    params.require(:profile_question).permit(:has_care_respon, :care_respon_value, :has_dv, :has_disability, :neurodiversity, :disability_type, :health_support_needed, :work_stress, :negative_impact, :improvement, :manage_finances, :debt_issues, :smokes, :exercises, :alcohol, :drugs, :internet, :user_id)
  end

  def check_user!
    unless current_user&.user?
      redirect_to root_path, alert: 'You are not authorized to access this page.'
    end
  end
end
