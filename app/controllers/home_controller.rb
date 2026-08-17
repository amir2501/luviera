class HomeController < ApplicationController
  def index
    @products = Product.limit(4)
  end
end