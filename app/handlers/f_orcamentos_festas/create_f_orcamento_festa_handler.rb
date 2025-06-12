module FOrcamentosFestas
  class CreateFOrcamentoFestaHandler
    def execute(command)
      params = command.params
      calcular_valor_total!(params)

      record = ::FOrcamentoFesta.new(params)

      if record.save
        Result.success(record, 201)
      else
        Result.failure(record.errors.full_messages.to_sentence, 422)
      end
    end

    private

    def calcular_valor_total!(params)
      quantidade = params[:quantidade].to_f
      valor_unitario = params[:valor_unitario].to_f
      params[:valor_total] = quantidade * valor_unitario
    end
  end
end
