# app/services/response_service.rb
class ResponseService
  include Pagy::Backend

  def self.pagy_index(query_result, params, controller)
    page     = (params[:page] || 1).to_i
    per_page = (params[:per_page] || Pagy::DEFAULT[:items]).to_i
  
    begin
      return render_success(controller, [], "Nenhum registro encontrado") if query_result.empty?
  
      if params[:page] == 'all'
        pagy = Pagy.new(count: query_result.size, page: 1, items: query_result.size)
  
        return render_success(controller, {
          items: ActiveModelSerializers::SerializableResource.new(query_result),
          pagination: {
            current_page: 1,
            total_pages: 1,
            total_count: query_result.size,
            per_page: query_result.size
          }
        }, "Registros encontrados com sucesso")
      end
  
      # Paginação normal
      pagy, paged = controller.send(
        :pagy,
        query_result,
        page:  page,
        items: per_page,
        limit: per_page
      )
  
      render_success(controller, {
        items: ActiveModelSerializers::SerializableResource.new(paged),
        pagination: {
          current_page: pagy.page,
          total_pages:  pagy.pages,
          total_count:  pagy.count,
          per_page:     per_page
        }
      }, "Registros encontrados com sucesso")
    rescue Pagy::OverflowError
      msg = "Página #{page} está fora do intervalo possível de páginas."
      render_error(controller, [msg], "Erro de paginação", :bad_request)
    end
  end
  

  # Método de sucesso para renderizar a resposta
  def self.render_success(controller, data, message)
    controller.render json: {
      success: true,
      message: message,
      data: data
    }, status: :ok
  end

  # Método de erro para renderizar a resposta de erro
  def self.render_error(controller, errors, message, status = :unprocessable_entity)
    controller.render json: {
      success: false,
      message: message,
      errors: errors
    }, status: status
  end

  # Método para validar erros
  def self.validation_error(controller, model, status = :unprocessable_entity)
    errors = model.errors.full_messages
    message = "Falha ao processar a requisição"
    render_error(controller, errors, message, status)
  end

  # Método de sucesso ao criar um modelo
  def self.creation_success(controller, model, status = 201)
    model_name = model.class.name.underscore.humanize.titleize
    message = "#{model_name} criado com sucesso"
    render_success(controller, ActiveModelSerializers::SerializableResource.new(model), message)
  end  

  # Método de sucesso ao atualizar um modelo
  def self.update_success(controller, model)
    model_name = model.class.name.underscore.humanize.titleize
    message = "#{model_name} atualizado com sucesso"
    render_success(controller, ActiveModelSerializers::SerializableResource.new(model), message)
  end  

  # Método de sucesso ao deletar um modelo
  def self.delete_success(controller, model)
    model_name = model.class.name.underscore.humanize.titleize
    message = "#{model_name} deletado com sucesso"
    render_success(controller, nil, message)
  end

  # Método de sucesso ao mostrar um modelo
  def self.show_success(controller, model)
    model_name = model.class.name.underscore.humanize.titleize
    message = "#{model_name} encontrado com sucesso"
    render_success(controller, model, message)
  end

  # ✅ Adicionado: método genérico de falha
  def self.operation_failure(controller, errors, message = "Falha ao realizar a operação", status = :unprocessable_entity)
    render_error(controller, Array(errors), message, status)
  end
end
