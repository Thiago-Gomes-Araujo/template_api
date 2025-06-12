
module ATipoUsuarios
  class ListarATipoUsuariosQuery
    def initialize(params)
      @params = params
    end

    def call
      ATipoUsuario.ransack(@params[:q]).result
    end
  end
end
