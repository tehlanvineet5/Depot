Rails.application.routes.draw do
  root "store#index", as: "store_index", via: :all
  constraints NonFirefoxConstraint.new do
    namespace :admin do
      resources :reports, only: [ :index ]
      resources :categories, only: [ :index ]
    end
    get "categories/index"
    get "admin" => "admin#index"
    get "/my-orders", to: "users#orders", as: :my_orders
    get "/my-items", to: "users#line_items", as: :my_items
    resources :users do
      collection do
        get :orders
        get :line_items
      end
    end
    get "/categories/:id/books",
        to: "categories#books",
        constraints: { id: /\d+/ },
        as: :category_books
    get "/categories/:id/books",
        to: redirect("/")
    resource :session
    resources :passwords, param: :token
    # root "store#index"
    # get "/", to: "store#index", as: :store_index
    resources :products, path: "books"
    resources :support_requests, only: %i[ index update ]
    scope "(:locale)" do
      resources :orders
      resources :line_items
      resources :carts
      # root "store#index", as: "store_index", via: :all
    end
    # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

    # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
    # Can be used by load balancers and uptime monitors to verify that the app is live.
    get "up" => "rails/health#show", as: :rails_health_check

    # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
    # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
    # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

    # Defines the root path route ("/")
    # root "posts#index"
  end
end
