module ATipoUsuarios
  class UpdateATipoUsuarioHandler
    def initialize(id, params)
      @id = id
      @params = params
    end

    def execute
      UpdateATipoUsuarioCommand.new(@id, @params).execute
    end
  end
end
