module GPessoas
  class UpdateGPessoaHandler
    def initialize(id, params)
      @id = id
      @params = params
    end

    def execute
      UpdateGPessoaCommand.new(@id, @params).execute
    end
  end
end
