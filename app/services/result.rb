class Result
  attr_reader :success, :value, :error, :status, :message

  def initialize(success:, value: nil, error: nil, status: nil, message: nil)
    @success = success
    @value = value
    @error = error
    @status = status || (success ? 200 : 400)
    @message = message || default_message
  end

  def success?
    @success
  end

  def failure?
    !@success
  end

  def self.success(value = nil, status = 200, message = nil)
    message ||= default_message_for(value, status)
    new(success: true, value: value, status: status, message: message)
  end

  def self.failure(error, status = 400, message = nil)
    message ||= error
    new(success: false, error: error, status: status, message: message)
  end

  def self.combine(*results)
    errors = results.select(&:failure?).map(&:error)
    return success if errors.empty?

    failure(errors.join(', '), 422, 'Falha na validação')
  end

  private

  def default_message
    if success
      self.class.default_message_for(value, status)  # <- aqui o ajuste
    else
      error
    end
  end


  def self.default_message_for(value, status)
    model_name = value&.class&.name&.humanize

    case status
    when 201 then "#{model_name} criada com sucesso"
    when 200 then "#{model_name} atualizada com sucesso"
    when 204 then "#{model_name} removida com sucesso"
    else "#{model_name} processada com sucesso"
    end
  end

end
