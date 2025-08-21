module Api
    module V1
      class AuthController < ApplicationController
        def signup
          user = User.new(user_params)
          if user.save
            token = JsonWebToken.encode({ sub: user.id })
            render json: { user: user.as_json(only: %i[id name email]),
                           token: token }, status: :created
          else
            render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
          end
        end
  
        def login
          user = User.find_by(email: params.dig(:user, :email))
          if user&.authenticate(params.dig(:user, :password))
            token = JsonWebToken.encode({ sub: user.id })
            render json: { user: user.as_json(only: %i[id name email]),
                           token: token }, status: :ok
          else
            render json: { error: 'Invalid email or password' }, status: :unauthorized
          end
        end
  
        private
  
        def user_params
          params.require(:user).permit(:name, :email, :password, :password_confirmation)
        end
      end
    end
  end
  