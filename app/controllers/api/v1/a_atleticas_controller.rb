class Api::V1::AAtleticasController < ApplicationController
  include Pagy::Backend
  rescue_from ActiveRecord::RecordNotFound, with: :record_not_found
  before_action :set_a_atletica, only: %i[show update destroy]

  def index
    query = AAtleticas::ListarAAtleticasQuery.new(params).call
    ResponseService.pagy_index(query, params, self)
  end

  def show
    @a_atletica = AAtleticas::BuscarAAtleticaQuery.new(params[:id]).call
    ResponseService.show_success(self, @a_atletica)
  end

  def create
    command = AAtleticas::CreateAAtleticaCommand.new(a_atletica_params)

    if command.is_a?(Result) && command.failure?
      return ResponseService.operation_failure(self, command.error, command.message, command.status)
    end

    handler = AAtleticas::CreateAAtleticaHandler.new
    result = handler.execute(command)

    if result.success?
      ResponseService.creation_success(self, result.value, result.status)
    else
      ResponseService.operation_failure(self, result.error, result.message, result.status)
    end
  end

  def update
    command = AAtleticas::UpdateAAtleticaCommand.new(params[:id], a_atletica_params)

    if command.is_a?(Result) && command.failure?
      return render_error(message: command.message, status: command.status)
    end

    handler = AAtleticas::UpdateAAtleticaHandler.new(params[:id], a_atletica_params)
    result = handler.execute

     if result.success?
      ResponseService.creation_success(self, result.value, result.status)
    else
      ResponseService.operation_failure(self, result.error, result.message, result.status)
    end
  end

  def destroy
    command = AAtleticas::DestroyAAtleticaCommand.new(params[:id])
    handler = AAtleticas::DestroyAAtleticaHandler.new(command)
    result = handler.execute

    if result.success?
      ResponseService.delete_success(self, result.value)  # <-- aqui é delete_success, não creation_success
    else
      ResponseService.operation_failure(self, result.error, result.message, result.status)
    end
  end


  private

  def set_a_atletica
    @a_atletica = AAtletica.find(params[:id])
  end

  def a_atletica_params
    ignorar = %w[deleted_at created_by updated_by]
    permitidos = AAtletica.column_names - ignorar
    params.require(:a_atletica).permit(permitidos.map(&:to_sym), :logo)
  end

  def record_not_found(exception)
    render_error(message: I18n.t('errors.record_not_found'), status: :not_found)
  end
end
