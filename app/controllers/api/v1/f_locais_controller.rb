class Api::V1::FLocaisController < ApplicationController
  include Pagy::Backend
  rescue_from ActiveRecord::RecordNotFound, with: :record_not_found
  before_action :set_f_local, only: %i[show update destroy]

  def index
    query = FLocais::ListarFLocaisQuery.new(params).call
    ResponseService.pagy_index(query, params, self)
  end

  def show
    result = FLocais::BuscarFLocalQuery.new(params[:id]).call
    ResponseService.show_success(self, result)
  end

  def create
    command = FLocais::CreateFLocalCommand.new(f_local_params)

    if command.is_a?(Result) && command.failure?
      return ResponseService.operation_failure(self, command.error, command.message, command.status)
    end

    handler = FLocais::CreateFLocalHandler.new
    result = handler.execute(command)

    if result.success?
      ResponseService.creation_success(self, result.value, result.status)
    else
      ResponseService.operation_failure(self, result.error, result.message, result.status)
    end
  end

  def update
    command = FLocais::UpdateFLocalCommand.new(params[:id], f_local_params)

    if command.is_a?(Result) && command.failure?
      return ResponseService.operation_failure(self, command.error, command.message, command.status)
    end

    handler = FLocais::UpdateFLocalHandler.new(params[:id], f_local_params)
    result = handler.execute

    if result.success?
      ResponseService.update_success(self, result.value)
    else
      ResponseService.operation_failure(self, result.error, result.message, result.status)
    end
  end

  def destroy
    command = FLocais::DestroyFLocalCommand.new(params[:id])
    handler = FLocais::DestroyFLocalHandler.new(command)
    result = handler.execute

    if result.success?
      ResponseService.delete_success(self, result.value)
    else
      ResponseService.operation_failure(self, result.error, result.message, result.status)
    end
  end

  private

  def set_f_local
    @f_local = FLocal.find(params[:id])
  end

  def f_local_params
    ignorar = %w[deleted_at created_by updated_by]
    permitidos = FLocal.column_names - ignorar
    params.require(:f_local).permit(permitidos.map(&:to_sym))
  end

  def record_not_found(_exception)
    ResponseService.render_error(self, [I18n.t('errors.record_not_found')], "Recurso não encontrado", :not_found)
  end
end
