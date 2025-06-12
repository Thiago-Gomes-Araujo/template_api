class Api::V1::FOrcamentosFestasController < ApplicationController
  include Pagy::Backend
  rescue_from ActiveRecord::RecordNotFound, with: :record_not_found
  before_action :set_f_orcamento_festa, only: %i[show update destroy]

  def index
    query = FOrcamentosFestas::ListarFOrcamentosFestasQuery.new(params).call
    ResponseService.pagy_index(query, params, self)
  end


  def show
    result = FOrcamentosFestas::BuscarFOrcamentoFestaQuery.new(params[:id]).call
    ResponseService.show_success(self, result)
  end

  # def create
  #   command = FOrcamentosFestas::CreateFOrcamentoFestaCommand.new(f_orcamento_festa_params)

  #   if command.is_a?(Result) && command.failure?
  #     return ResponseService.operation_failure(self, command.error, command.message, command.status)
  #   end

  #   handler = FOrcamentosFestas::CreateFOrcamentoFestaHandler.new
  #   result = handler.execute(command)

  #   if result.success?
  #     ResponseService.creation_success(self, result.value, result.status)
  #   else
  #     ResponseService.operation_failure(self, result.error, result.message, result.status)
  #   end
  # end

  def create
    f_festa_id = params[:f_festa_id]
    items = params[:f_orcamento_festa]

    unless f_festa_id.present? && items.is_a?(Array)
      return ResponseService.operation_failure(self, "Parâmetros inválidos", "f_festa_id e lista de orçamentos são obrigatórios", 400)
    end

    results = []

    items.each do |item|
      item_with_festa = item.to_unsafe_h.merge(f_festa_id: f_festa_id)

      command = FOrcamentosFestas::CreateFOrcamentoFestaCommand.new(item_with_festa)

      if command.is_a?(Result) && command.failure?
        return ResponseService.operation_failure(self, command.error, command.message, command.status)
      end

      handler = FOrcamentosFestas::CreateFOrcamentoFestaHandler.new
      result = handler.execute(command)

      unless result.success?
        return ResponseService.operation_failure(self, result.error, result.message, result.status)
      end

      results << result.value
    end

    ResponseService.creation_success(self, results, 201)
  end


  def update
    command = FOrcamentosFestas::UpdateFOrcamentoFestaCommand.new(params[:id], f_orcamento_festa_params)

    if command.is_a?(Result) && command.failure?
      return ResponseService.operation_failure(self, command.error, command.message, command.status)
    end

    handler = FOrcamentosFestas::UpdateFOrcamentoFestaHandler.new(params[:id], f_orcamento_festa_params)
    result = handler.execute

    if result.success?
      ResponseService.update_success(self, result.value)
    else
      ResponseService.operation_failure(self, result.error, result.message, result.status)
    end
  end

  def destroy
    command = FOrcamentosFestas::DestroyFOrcamentoFestaCommand.new(params[:id])
    handler = FOrcamentosFestas::DestroyFOrcamentoFestaHandler.new(command)
    result = handler.execute

    if result.success?
      ResponseService.delete_success(self, result.value)
    else
      ResponseService.operation_failure(self, result.error, result.message, result.status)
    end
  end

  private

  def set_f_orcamento_festa
    @f_orcamento_festa = FOrcamentoFesta.find(params[:id])
  end

  def f_orcamento_festa_params
    ignorar = %w[deleted_at created_by updated_by]
    permitidos = FOrcamentoFesta.column_names - ignorar
    params.require(:f_orcamento_festa).permit(permitidos.map(&:to_sym))
  end

  def record_not_found(_exception)
    ResponseService.render_error(self, [I18n.t('errors.record_not_found')], "Recurso não encontrado", :not_found)
  end
end
