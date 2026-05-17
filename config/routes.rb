Rails.application.routes.draw do
  # Email preview (development only)
  mount LetterOpenerWeb::Engine, at: "/letter_opener" if Rails.env.development?

  # Health check
  get "up" => "rails/health#show", as: :rails_health_check

  # Web authentication via Devise (session-based)
  devise_for :users, controllers: {
    sessions:      "devise/sessions",
    registrations: "devise/registrations",
    passwords:     "devise/passwords"
  }

  # Protected web routes
  authenticate :user do
    get "dashboard", to: "dashboard#index", as: :dashboard
  end

  # Redirect root: unauthenticated users go to sign in
  root to: redirect("/users/sign_in")

  # API token auth via devise_token_auth
  namespace :api do
    namespace :v1 do
      mount_devise_token_auth_for "User", at: "auth"
    end
  end
end
