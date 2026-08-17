class Admin::ProductsController < ApplicationController

  def index
    @products = Product.all

    @orders = Order.includes(:order_items).order(created_at: :desc)

    @revenue = Order.sum(:total)
  end

  def new
    @product = Product.new
  end

  def create
    @product = Product.new(product_params)

    if @product.save
      redirect_to admin_products_path
    else
      render :new
    end
  end

  def edit
    @product = Product.find(params[:id])
  end

  def update
    @product = Product.find(params[:id])

    if @product.update(product_params)
      redirect_to admin_products_path
    else
      render :edit
    end
  end

  def destroy
    @product = Product.find(params[:id])

    if @product.order_items.exists?

      redirect_to admin_products_path,
                  alert: "This product cannot be deleted because it exists in customer orders."

    else

      @product.destroy

      redirect_to admin_products_path,
                  notice: "Product deleted successfully."

    end
  end
  private

  def product_params
    params.require(:product).permit(
      :name,
      :description,
      :price,
      :stock,
      :image
    )
  end

end