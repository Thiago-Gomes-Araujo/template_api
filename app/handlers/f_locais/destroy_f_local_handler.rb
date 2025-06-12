module FLocais
  class DestroyFLocalHandler
    def initialize(command)
      @command = command
    end

    def execute
      @command.execute
    end
  end
end
