module FOrcamentosFestas
  class ListarFOrcamentosFestasQuery
    def initialize(params)
      @params = params
    end

    def call
      FOrcamentoFesta.ransack(@params[:q]).result
    end
  end
end
