Rails.application.routes.draw do
  resources :books
  post "members/:id/promote", to: "members#promote"
  patch "clubs/:id", to: "clubs#update"
  post "setup/admin", to: "setup#seed"
end
