class CartController < ApplicationController
  def add
    current_cart << params[:id]
    redirect_to cart_path
  end

  def show
    @products = Product.find(current_cart)
  end

  def remove
    session[:cart] ||= []

    session[:cart].reject! { |id| id == params[:id].to_i }

    redirect_to cart_path,
                notice: "Product removed from cart."
  end
end