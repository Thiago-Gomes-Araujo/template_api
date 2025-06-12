module AAtleticas
  class UpdateAAtleticaHandler
    def initialize(id, params)
      @id = id
      @params = params
    end

    def execute
      UpdateAAtleticaCommand.new(@id, @params).execute
    end
  end
end
