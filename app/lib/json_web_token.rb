module JsonWebToken
    def self.encode(payload, exp = 24.hours.from_now)
      payload[:exp] = exp.to_i
      JWT.encode(payload, secret_key, 'HS256')
    end
  
    def self.decode(token)
      decoded = JWT.decode(token, secret_key, true, { algorithm: 'HS256' })
      HashWithIndifferentAccess.new(decoded[0])
    rescue JWT::DecodeError
      nil
    end
  
    def self.secret_key
      ENV.fetch('JWT_SECRET') { Rails.application.credentials.jwt_secret }
    end
  end
  