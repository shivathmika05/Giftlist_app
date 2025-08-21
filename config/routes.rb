namespace :api do
  namespace :v1 do
    get    'users/:id', to: 'users#show'
    patch  'users/:id', to: 'users#update'
    put    'users/:id', to: 'users#update'
    delete 'users/:id', to: 'users#destroy'
    post '/signup', to: 'users#signup'
   

    

  end
end


