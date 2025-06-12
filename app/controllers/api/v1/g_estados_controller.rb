class Api::V1::GEstadosController < ApplicationController
  include Pagy::Backend
  rescue_from ActiveRecord::RecordNotFound, with: :record_not_found
  before_action :set_g_estado, only: %i[show update destroy]

  def index
    query = GEstados::ListarGEstadosQuery.new(params).call
    ResponseService.pagy_index(query, params, self)
  end

  def show
    result = GEstados::BuscarGEstadoQuery.new(params[:id]).call
    ResponseService.show_success(self, result)
  end

  def create
    command = GEstados::CreateGEstadoCommand.new(g_estado_params)

    if command.is_a?(Result) && command.failure?
      return ResponseService.operation_failure(self, command.error, command.message, command.status)
    end

    handler = GEstados::CreateGEstadoHandler.new
    result = handler.execute(command)

    if result.success?
      ResponseService.creation_success(self, result.value, result.status)
    else
      ResponseService.operation_failure(self, result.error, result.message, result.status)
    end
  end

  def update
    command = GEstados::UpdateGEstadoCommand.new(params[:id], g_estado_params)

    if command.is_a?(Result) && command.failure?
      return ResponseService.operation_failure(self, command.error, command.message, command.status)
    end

    handler = GEstados::UpdateGEstadoHandler.new(params[:id], g_estado_params)
    result = handler.execute

    if result.success?
      ResponseService.update_success(self, result.value)
    else
      ResponseService.operation_failure(self, result.error, result.message, result.status)
    end
  end

  def destroy
    command = GEstados::DestroyGEstadoCommand.new(params[:id])
    handler = GEstados::DestroyGEstadoHandler.new(command)
    result = handler.execute

    if result.success?
      ResponseService.delete_success(self, result.value)
    else
      ResponseService.operation_failure(self, result.error, result.message, result.status)
    end
  end

  private

  def set_g_estado
    @g_estado = GEstado.find(params[:id])
  end

  def g_estado_params
    ignorar = %w[deleted_at created_by updated_by]
    permitidos = GEstado.column_names - ignorar
    params.require(:g_estado).permit(permitidos.map(&:to_sym))
  end

  def record_not_found(_exception)
    ResponseService.render_error(self, [I18n.t('errors.record_not_found')], "Recurso não encontrado", :not_found)
  end
end
