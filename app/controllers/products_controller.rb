# app/controllers/products_controller.rb
class ProductsController < ApplicationController
  before_action :require_login, except: [:index]

  def index
    @products = Product.all
  end

  def new
    @product = current_user.products.build
  end

  def create
    @product = current_user.products.build(product_params)
    if @product.save
      redirect_to root_path, notice: "Product created"
    else
      render :new
    end
  end
  def show
    @product = Product.find(params[:id])
  end
   def destroy_image
    @product = Product.find(params[:product_id])
    image = @product.images.find(params[:image_id])
    image.purge
    redirect_to products_path, notice: "Image deleted."
  end

  private

  def product_params
    params.require(:product).permit(:name, :description,:price,images: [])
  end

  def require_login
    redirect_to login_path unless current_user
  end

  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
  end
end
