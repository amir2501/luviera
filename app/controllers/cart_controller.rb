class CartController < ApplicationController
  def add
    current_cart << params[:id]
    redirect_to cart_path
  end

  def show
    @products = Product.find(current_cart)
  end
end