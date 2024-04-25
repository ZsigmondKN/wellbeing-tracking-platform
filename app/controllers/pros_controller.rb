class ProsController < ApplicationController
  before_action :set_pro, only: %i[ show edit update destroy ]

  # GET /pros
  def index
    @pros = Pro.all
  end

  # GET /pros/1
  def show
  end

  # GET /pros/new
  def new
    @pro = Pro.new
  end

  # GET /pros/1/edit
  def edit
  end

  # POST /pros
  def create
    @pro = Pro.new(pro_params)

    if @pro.save
      redirect_to @pro, notice: "Pro was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /pros/1
  def update
    if @pro.update(pro_params)
      redirect_to @pro, notice: "Pro was successfully updated.", status: :see_other
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /pros/1
  def destroy
    @pro.destroy
    redirect_to pros_url, notice: "Pro was successfully destroyed.", status: :see_other
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_pro
      @pro = Pro.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def pro_params
      params.require(:pro).permit(:user_id, :name, :description, :cost)
    end
end
