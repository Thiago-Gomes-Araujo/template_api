class Api::V1::FFestasController < ApplicationController
  include Pagy::Backend
  rescue_from ActiveRecord::RecordNotFound, with: :record_not_found
  before_action :set_f_festa, only: %i[show update destroy]

  def index
    query = FFestas::ListarFFestasQuery.new(params).call
    ResponseService.pagy_index(query, params, self)
  end

  def show
    result = FFestas::BuscarFFestaQuery.new(params[:id]).call
    ResponseService.show_success(self, result)
  end

  def create
    command = FFestas::CreateFFestaCommand.new(f_festa_params)

    if command.is_a?(Result) && command.failure?
      return ResponseService.operation_failure(self, command.error, command.message, command.status)
    end

    handler = FFestas::CreateFFestaHandler.new
    result = handler.execute(command)

    if result.success?
      ResponseService.creation_success(self, result.value, result.status)
    else
      ResponseService.operation_failure(self, result.error, result.message, result.status)
    end
  end

  def update
    command = FFestas::UpdateFFestaCommand.new(params[:id], f_festa_params)

    if command.is_a?(Result) && command.failure?
      return ResponseService.operation_failure(self, command.error, command.message, command.status)
    end

    handler = FFestas::UpdateFFestaHandler.new(params[:id], f_festa_params)
    result = handler.execute

    if result.success?
      ResponseService.update_success(self, result.value)
    else
      ResponseService.operation_failure(self, result.error, result.message, result.status)
    end
  end

  def destroy
    command = FFestas::DestroyFFestaCommand.new(params[:id])
    handler = FFestas::DestroyFFestaHandler.new(command)
    result = handler.execute

    if result.success?
      ResponseService.delete_success(self, result.value)
    else
      ResponseService.operation_failure(self, result.error, result.message, result.status)
    end
  end

  private

  def set_f_festa
    @f_festa = FFesta.find(params[:id])
  end

  def f_festa_params
    ignorar = %w[deleted_at created_by updated_by]
    permitidos = FFesta.column_names - ignorar
    params.require(:f_festa).permit(permitidos.map(&:to_sym), :capa)
  end

  def record_not_found(_exception)
    ResponseService.render_error(self, [I18n.t('errors.record_not_found')], "Recurso não encontrado", :not_found)
  end
end
