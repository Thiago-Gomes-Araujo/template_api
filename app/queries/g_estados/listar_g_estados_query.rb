
module GEstados
  class ListarGEstadosQuery
    def initialize(params)
      @params = params
    end

    def call
      GEstado.ransack(@params[:q]).result
    end
  end
end
