module GCidades
  class UpdateGCidadeHandler
    def initialize(id, params)
      @id = id
      @params = params
    end

    def execute
      UpdateGCidadeCommand.new(@id, @params).execute
    end
  end
end
