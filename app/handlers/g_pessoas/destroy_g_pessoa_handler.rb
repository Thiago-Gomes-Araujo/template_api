module GPessoas
  class DestroyGPessoaHandler
    def initialize(command)
      @command = command
    end

    def execute
      @command.execute
    end
  end
end
