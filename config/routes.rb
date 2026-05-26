Rails.application.routes.draw do
  root "quiz#show"

  resource :quiz, controller: "quiz", only: [:show] do
    post :answer
  end
end
