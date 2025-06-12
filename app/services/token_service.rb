class TokenService
 
  def self.generate_access_token(user)
    g_pessoa = GPessoa.find_by(user_id: user.id, deleted_at: nil)
  
    payload = {
      user_id: user.id,
      nome_completo: user.nome_completo,
      a_tipo_usuario_id: user.a_tipo_usuario_id,
      a_papel_id: user.a_papel_id,
      email: user.email,
      status: user.status,
      exp: 24.hours.from_now.to_i
    }
  
    if g_pessoa
      payload[:a_atletica_id] = g_pessoa.a_atletica_id
    end
  
    JWT.encode(payload, secret_key, 'HS256')
  end
  

  def self.generate_refresh_token(user)
    refresh_token = SecureRandom.hex(64)
    user.update(refresh_token: refresh_token)
    refresh_token
  end

  def self.decode_access_token(token)
    begin
      decoded = JWT.decode(token, secret_key, true, { algorithm: 'HS256' })
      decoded.first
    rescue JWT::DecodeError => e
      nil
    end
  end

  def self.valid_refresh_token?(user, refresh_token)
    user.refresh_token == refresh_token
  end

  def self.refresh_access_token(user)
    generate_access_token(user)
  end

  # Método para invalidar o refresh token anterior
  def self.invalidate_old_refresh_token(user)
    user.update(refresh_token: nil) # Remove o refresh token antigo
  end

  private

  def self.secret_key
    ENV['JWT_SECRET_KEY']
  end
end
