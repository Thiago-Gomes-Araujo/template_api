
module AAtleticas
  class ListarAAtleticasQuery
    def initialize(params)
      @params = params
    end

    def call
      AAtletica.ransack(@params[:q]).result
    end
  end
end
