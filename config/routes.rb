Rails.application.routes.draw do
  get "home/index"

  # root "products#index"
  root "home#index"
  resources :products, only: [:index, :show]

  namespace :admin do
    root "products#index"

    resources :products
  end

  post "cart/add/:id", to: "cart#add", as: :add_to_cart

  get "cart", to: "cart#show"
  post "checkout", to: "orders#create"
  delete "cart/remove/:id", to: "cart#remove", as: :remove_from_cart
end

# before_action :authenticate_admin
#
# def authenticate_admin
#   redirect_to root_path unless session[:admin]
# end