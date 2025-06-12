module FOrcamentosFestas
  class UpdateFOrcamentoFestaCommand
    attr_reader :id, :params

    def self.new(id, params)
      if id.blank? || params.blank?
        return Result.failure("Parâmetros ausentes: id e/ou dados para atualização", 400)
      end
      super(id, params)
    end

    def initialize(id, params)
      @id = id
      @params = params
    end

    def execute
      resource = ::FOrcamentoFesta.find(@id)
      if resource.update(@params)
        Result.success(resource, 200) # Mensagem automática: "Model atualizada com sucesso"
      else
        Result.failure(resource.errors.full_messages.to_sentence, 422)
      end
    rescue ActiveRecord::RecordNotFound
      Result.failure("Registro não encontrado com id #{@id}", 404)
    end
  end
end
