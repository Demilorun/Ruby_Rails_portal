Rails.application.routes.draw do
  devise_for :users

  root "home#index"

  # Add these if you have Event and Attendance controllers
  resources :events
  resources :attendances
end
