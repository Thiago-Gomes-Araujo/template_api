
module GCidades
  class BuscarGCidadeQuery
    def initialize(id)
      @id = id
    end

    def call
      GCidade.find(@id)
    end
  end
end
