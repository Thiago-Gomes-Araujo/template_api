module FLocais
  class UpdateFLocalHandler
    def initialize(id, params)
      @id = id
      @params = params
    end

    def execute
      UpdateFLocalCommand.new(@id, @params).execute
    end
  end
end
