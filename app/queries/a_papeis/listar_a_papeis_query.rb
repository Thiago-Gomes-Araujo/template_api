
module APapels
  class ListarAPapelsQuery
    def initialize(params)
      @params = params
    end

    def call
      APapel.ransack(@params[:q]).result
    end
  end
end
