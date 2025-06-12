
module GPessoas
  class ListarGPessoasQuery
    def initialize(params)
      @params = params
    end

    def call
      GPessoa.ransack(@params[:q]).result
    end
  end
end
