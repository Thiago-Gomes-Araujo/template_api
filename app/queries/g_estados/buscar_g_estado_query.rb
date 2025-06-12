
module GEstados
  class BuscarGEstadoQuery
    def initialize(id)
      @id = id
    end

    def call
      GEstado.find(@id)
    end
  end
end
