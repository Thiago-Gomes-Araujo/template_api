module GEstados
  class UpdateGEstadoHandler
    def initialize(id, params)
      @id = id
      @params = params
    end

    def execute
      UpdateGEstadoCommand.new(@id, @params).execute
    end
  end
end
