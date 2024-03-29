Rails.application.routes.draw do
  root to: "orders#index"
  devise_for :users, skip: [ :sessions ]
  devise_scope :user do
    get 'login' => 'sessions#new', :as => :new_user_session
    post 'login' => 'sessions#create', :as => :user_session
    get 'logout' => 'sessions#destroy', :as => :destory_user_session
  end

  resources :orders do
    get :permission_policy

    resources :deliveries do
      member do
      end
    end
  end

  resources :audits
  # API
  post 'projects/permission' => 'projects#permission'
end
