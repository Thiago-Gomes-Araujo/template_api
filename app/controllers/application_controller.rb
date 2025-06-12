class ApplicationController < ActionController::API
  before_action :authenticate_user!
  after_action  :clear_thread_context

  private

  def authenticate_user!
    auth_header = request.headers['Authorization']
    unless auth_header&.start_with?('Bearer ')
      return render json: { error: 'Token não fornecido ou inválido' }, status: :unauthorized
    end

    token   = auth_header.split(' ').last
    decoded = TokenService.decode_access_token(token)
    unless decoded
      return render json: { error: 'Token inválido ou expirado' }, status: :unauthorized
    end

    @current_user = User.find_by(id: decoded['user_id'])
    unless @current_user
      return render json: { error: 'Usuário não encontrado' }, status: :unauthorized
    end

    # grava nos threads:
    Thread.current[:user_id]         = @current_user.id
    Thread.current[:a_atletica_id]   = @current_user.g_pessoa&.a_atletica_id
  end

  def clear_thread_context
    Thread.current[:user_id]       = nil
    Thread.current[:a_atletica_id] = nil
  end

  def current_user
    @current_user
  end
end
