class ApplicationController < ActionController::API
    include ActionController::Cookies
  
    rescue_from ActiveRecord::RecordNotFound, with: :render_not_found
    rescue_from ActionController::ParameterMissing, with: :render_bad_request
  
    before_action :set_default_format
  
    private
  
    def set_default_format
      request.format = :json
    end
  
    # This method already handles JWT auth
    def authenticate!
      header = request.headers['Authorization']
      token = header&.split(' ')&.last
      payload = JsonWebToken.decode(token)
  
      return render json: { error: 'Unauthorized' }, status: :unauthorized unless payload
  
      @current_user = User.find_by(id: payload[:sub])
      render json: { error: 'Unauthorized' }, status: :unauthorized unless @current_user
    end
  
    def current_user
      @current_user
    end
  
    def render_not_found(e)
      render json: { error: e.message }, status: :not_found
    end
  
    def render_bad_request(e)
      render json: { error: e.message }, status: :bad_request
    end
  end
  