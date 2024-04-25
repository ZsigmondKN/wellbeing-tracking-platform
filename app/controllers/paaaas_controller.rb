class PaaaasController < ApplicationController
  before_action :set_paaaa, only: %i[ show edit update destroy ]

  # GET /paaaas
  def index
    @paaaas = Paaaa.all
  end

  # GET /paaaas/1
  def show
  end

  # GET /paaaas/new
  def new
    @paaaa = Paaaa.new
  end

  # GET /paaaas/1/edit
  def edit
  end

  # POST /paaaas
  def create
    @paaaa = Paaaa.new(paaaa_params)

    if @paaaa.save
      redirect_to @paaaa, notice: "Paaaa was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /paaaas/1
  def update
    if @paaaa.update(paaaa_params)
      redirect_to @paaaa, notice: "Paaaa was successfully updated.", status: :see_other
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /paaaas/1
  def destroy
    @paaaa.destroy
    redirect_to paaaas_url, notice: "Paaaa was successfully destroyed.", status: :see_other
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_paaaa
      @paaaa = Paaaa.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def paaaa_params
      params.require(:paaaa).permit(:user_id, :name, :description, :cost)
    end
end
