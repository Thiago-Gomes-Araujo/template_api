
module AAtleticas
  class BuscarAAtleticaQuery
    def initialize(id)
      @id = id
    end

    def call
      AAtletica.find(@id)
    end
  end
end
