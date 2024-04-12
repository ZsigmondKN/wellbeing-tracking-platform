class JourneySurveysController < ApplicationController
  before_action :set_journey_survey, only: %i[ show edit update destroy ]

  def admin
    @journey_surveys = JourneySurvey.column_names
  end
  
  # GET /journey_surveys
  def index
    @journey_surveys = JourneySurvey.all
  end

  # GET /journey_surveys/1
  def show
  end

  # GET /journey_surveys/new
  def new
    @journey_survey = JourneySurvey.new
  end

  # GET /journey_surveys/1/edit
  def edit
  end

  # POST /journey_surveys
  def create
    @journey_survey = JourneySurvey.new(journey_survey_params)

    if @journey_survey.save
      redirect_to @journey_survey, notice: "Journey survey was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /journey_surveys/1
  def update
    if @journey_survey.update(journey_survey_params)
      redirect_to @journey_survey, notice: "Journey survey was successfully updated.", status: :see_other
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /journey_surveys/1
  def destroy
    @journey_survey.destroy
    redirect_to journey_surveys_url, notice: "Journey survey was successfully destroyed.", status: :see_other
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_journey_survey
      @journey_survey = JourneySurvey.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def journey_survey_params
      params.require(:journey_survey).permit(:confidence, :wellbeing, :relationship, :financial, :stress, :alcohol, :exercise)
    end
end
