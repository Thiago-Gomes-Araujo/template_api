class AuthController < ApplicationController
 before_action :authenticate_user!, except: [:login, :register, :forgot_password, :reset_password]
#  before_authorize_endpoint roles: [], except: [:register]

  def register
    @user = User.new(user_params)
    if @user.save
      render json: @user, status: :created
    else
      render json: { errors: @user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def login
    user = User.find_by(email: params[:email])
  
    if user&.valid_password?(params[:password])
      # Gerar tokens de acesso e refresh
      access_token = TokenService.generate_access_token(user)
      refresh_token = TokenService.generate_refresh_token(user)
  
      # Responder com os tokens
      render json: {
        access_token: access_token,
        refresh_token: refresh_token
      }, status: :ok
    else
      render json: { error: 'Credenciais inválidas' }, status: :unauthorized
    end
  end

  def refresh_token
    refresh_token = params[:refresh_token]
    user = User.find_by(refresh_token: refresh_token)

    if user && TokenService.valid_refresh_token?(user, refresh_token)
      new_access_token = TokenService.refresh_access_token(user)
      render json: { access_token: new_access_token }, status: :ok
    else
      render json: { error: 'Refresh Token inválido ou expirado' }, status: :unauthorized
    end
  end

  def reset_password
    raw_token = params[:reset_password_token]
    if raw_token.blank?
      return render json: { error: 'Token é obrigatório.' }, status: :bad_request
    end

    # Devise armazena no banco o digest do token, então precisamos gerar o digest
    digested_token = Devise.token_generator.digest(User, :reset_password_token, raw_token)
    @user = User.find_by(reset_password_token: digested_token)

    if @user.nil?
      return render json: { error: 'Token inválido.' }, status: :not_found
    end

    if @user.reset_password_sent_at < 15.minutes.ago
      return render json: { error: 'Token expirado.' }, status: :unprocessable_entity
    end

    if params[:password] != params[:password_confirmation]
      return render json: { error: 'A senha e confirmação não coincidem.' }, status: :unprocessable_entity
    end

    if @user.update(
         password: params[:password],
         password_confirmation: params[:password_confirmation],
         reset_password_token: nil,
         reset_password_sent_at: nil
       )
      render json: { message: 'Senha redefinida com sucesso.' }, status: :ok
    else
      render json: { error: @user.errors.full_messages }, status: :unprocessable_entity
    end
  end


  def logout
    current_user.update(refresh_token: nil) if current_user
    head :no_content
  end

  def forgot_password
    user = User.find_by(email: params[:email])
    if user
      user.send_reset_password_instructions
      render json: { message: 'Instruções de recuperação de senha enviadas.' }, status: :ok
    else
      render json: { error: 'Email não encontrado.' }, status: :not_found
    end
  end

  def user_profile
    render json: current_user, status: :ok
  end

  def update_password
    @user = current_user
  
    if @user&.valid_password?(params[:current_password])
      if params[:current_password] == params[:new_password]
        return render json: { error: 'A senha atual não pode ser igual à anterior.' }, status: :unprocessable_entity
      end
  
      if params[:new_password] != params[:password_confirmation]
        return render json: { error: 'A senha e a confirmação não coincidem.' }, status: :unprocessable_entity
      end
  
      if @user.update(password: params[:new_password], password_confirmation: params[:password_confirmation], primeiro_acesso: false)
        # Invalidar o refresh token antigo
        TokenService.invalidate_old_refresh_token(@user)
  
        # Gerar novos tokens
        access_token = TokenService.generate_access_token(@user)
        refresh_token = TokenService.generate_refresh_token(@user)
        
        render json: { 
          message: 'Senha atualizada com sucesso.', 
          access_token: access_token, 
          refresh_token: refresh_token 
        }, status: :ok
      else
        render json: { error: 'Erro ao atualizar a senha.' }, status: :unprocessable_entity
      end
    else
      render json: { error: 'Senha informada ou E-mail está inválido.' }, status: :not_found
    end
  end
  

  private

  def user_params
    params.permit(:nome_completo, :email, :telefone, :cpf, :status, :password, :password_confirmation, :a_tipo_usuario_id, :a_papel_id, :current_password, :token)
  end

  def current_user
    @current_user
  end
end
