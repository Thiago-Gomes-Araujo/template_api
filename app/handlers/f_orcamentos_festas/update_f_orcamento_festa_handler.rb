module FOrcamentosFestas
  class UpdateFOrcamentoFestaHandler
    def initialize(id, params)
      @id = id
      @params = params
    end

    def execute
      calcular_valor_total!
      UpdateFOrcamentoFestaCommand.new(@id, @params).execute
    end

    private

    def calcular_valor_total!
      quantidade = @params[:quantidade].to_f
      valor_unitario = @params[:valor_unitario].to_f
      @params[:valor_total] = quantidade * valor_unitario
    end
  end
end
