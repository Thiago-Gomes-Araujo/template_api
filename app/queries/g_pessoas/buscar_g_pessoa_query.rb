
module GPessoas
  class BuscarGPessoaQuery
    def initialize(id)
      @id = id
    end

    def call
      GPessoa.find(@id)
    end
  end
end
