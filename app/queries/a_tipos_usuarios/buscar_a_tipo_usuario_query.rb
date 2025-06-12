
module ATipoUsuarios
  class BuscarATipoUsuarioQuery
    def initialize(id)
      @id = id
    end

    def call
      ATipoUsuario.find(@id)
    end
  end
end
