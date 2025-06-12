
module FOrcamentosFestas
  class BuscarFOrcamentoFestaQuery
    def initialize(id)
      @id = id
    end

    def call
      FOrcamentoFesta.find(@id)
    end
  end
end
