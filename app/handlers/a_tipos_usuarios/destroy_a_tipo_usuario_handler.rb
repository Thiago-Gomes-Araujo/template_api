module ATipoUsuarios
  class DestroyATipoUsuarioHandler
    def initialize(command)
      @command = command
    end

    def execute
      @command.execute
    end
  end
end
