class Api::V1::GPessoasController < ApplicationController
  include Pagy::Backend
  rescue_from ActiveRecord::RecordNotFound, with: :record_not_found
  before_action :set_g_pessoa, only: %i[show update destroy]

  def index
    query = GPessoas::ListarGPessoasQuery.new(params).call
    ResponseService.pagy_index(query, params, self)
  end

  def show
    result = GPessoas::BuscarGPessoaQuery.new(params[:id]).call
    ResponseService.show_success(self, result)
  end

  def create
    command = GPessoas::CreateGPessoaCommand.new(g_pessoa_params)

    if command.is_a?(Result) && command.failure?
      return ResponseService.operation_failure(self, command.error, command.message, command.status)
    end

    handler = GPessoas::CreateGPessoaHandler.new
    result = handler.execute(command)

    if result.success?
      ResponseService.creation_success(self, result.value, result.status)
    else
      ResponseService.operation_failure(self, result.error, result.message, result.status)
    end
  end

  def update
    command = GPessoas::UpdateGPessoaCommand.new(params[:id], g_pessoa_params)

    if command.is_a?(Result) && command.failure?
      return ResponseService.operation_failure(self, command.error, command.message, command.status)
    end

    handler = GPessoas::UpdateGPessoaHandler.new(params[:id], g_pessoa_params)
    result = handler.execute

    if result.success?
      ResponseService.update_success(self, result.value)
    else
      ResponseService.operation_failure(self, result.error, result.message, result.status)
    end
  end

  def destroy
    command = GPessoas::DestroyGPessoaCommand.new(params[:id])
    handler = GPessoas::DestroyGPessoaHandler.new(command)
    result = handler.execute

    if result.success?
      ResponseService.delete_success(self, result.value)
    else
      ResponseService.operation_failure(self, result.error, result.message, result.status)
    end
  end

  private

  def set_g_pessoa
    @g_pessoa = GPessoa.find(params[:id])
  end

  def g_pessoa_params
    ignorar = %w[deleted_at created_by updated_by]
    permitidos = GPessoa.column_names - ignorar

    # Atributos virtuais do User
    user_attrs = %i[
      user_email
      user_password
      user_nome_completo
      user_telefone
      user_cpf
      user_a_tipo_usuario_id
      user_a_papel_id
    ]

    params.require(:g_pessoa).permit(*(permitidos.map(&:to_sym) + user_attrs))
  end

  def record_not_found(_exception)
    ResponseService.render_error(self, [I18n.t('errors.record_not_found')], "Recurso não encontrado", :not_found)
  end
end
