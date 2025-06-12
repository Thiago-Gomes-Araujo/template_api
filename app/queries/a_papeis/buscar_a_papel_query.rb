
module APapels
  class BuscarAPapelQuery
    def initialize(id)
      @id = id
    end

    def call
      APapel.find(@id)
    end
  end
end
