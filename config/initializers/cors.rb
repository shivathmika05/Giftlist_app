Rails.application.config.middleware.insert_before 0, Rack::Cors do
    allow do
      origins '*' # lock this down to your frontend host(s) in prod
      resource '*',
        headers: :any,
        expose: ['Authorization'],
        methods: %i[get post put patch delete options head]
    end
  end
  
