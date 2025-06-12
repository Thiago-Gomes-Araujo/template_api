
module FFestas
  class BuscarFFestaQuery
    def initialize(id)
      @id = id
    end

    def call
      FFesta.find(@id)
    end
  end
end
