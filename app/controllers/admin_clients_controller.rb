class AdminClientsController < ApplicationController
  before_action :set_clients_list, only: %i[ edit update destroy ]

  def index
    @clients = ClientsList.all
  end


  def show
  end

  def new
    @client = ClientsList.new
  end

  def edit
  end
      
  # def create
  #   category_params = params.require(:category).permit(:code, :name)
  #   @category = Category.new(category_params)
  
  #   if @category.save
  #     redirect_to new_category_path, notice: 'Category was created.'
  #   else
  #     render :new
  #   end
  # end

  # def update
  #   if @category.update(category_params)
  #     redirect_to category_path, notice: "Category was successfully updated.", status: :see_other
  #   else
  #     render :edit, status: :unprocessable_entity
  #   end
  # end

  # def destroy
  #   @category.destroy
  #   redirect_to categories_url, notice: "Product was successfully destroyed.", status: :see_other
  # end


  private
    # Use callbacks to share common setup or constraints between actions.
    def set_clients_list
      @client = ClientsList.find(params[:id])
    end
end
