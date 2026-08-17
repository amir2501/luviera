class OrdersController < ApplicationController

  def create
    cart = session[:cart] || []

    products = Product.find(cart)

    order = Order.create!(
      status: "pending",
      total: products.sum(&:price)
    )

    products.each do |product|
      order.order_items.create!(
        product: product,
        quantity: 1,
        price: product.price
      )
    end

    session[:cart] = []

    redirect_to cart_path, notice: "Order created successfully."
  end

end