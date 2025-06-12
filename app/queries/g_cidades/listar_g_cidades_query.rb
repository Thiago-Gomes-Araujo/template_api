
module GCidades
  class ListarGCidadesQuery
    def initialize(params)
      @params = params
    end

    def call
      GCidade.ransack(@params[:q]).result
    end
  end
end
