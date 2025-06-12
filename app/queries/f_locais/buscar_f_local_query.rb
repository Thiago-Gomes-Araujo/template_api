
module FLocais
  class BuscarFLocalQuery
    def initialize(id)
      @id = id
    end

    def call
      FLocal.find(@id)
    end
  end
end
