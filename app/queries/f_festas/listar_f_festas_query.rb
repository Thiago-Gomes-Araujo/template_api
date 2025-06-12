
module FFestas
  class ListarFFestasQuery
    def initialize(params)
      @params = params
    end

    def call
      FFesta.ransack(@params[:q]).result
    end
  end
end
