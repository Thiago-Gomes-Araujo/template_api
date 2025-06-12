
module FLocais
  class ListarFLocaisQuery
    def initialize(params)
      @params = params
    end

    def call
      FLocal.ransack(@params[:q]).result
    end
  end
end
