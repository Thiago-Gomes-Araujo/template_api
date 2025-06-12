module FFestas
  class UpdateFFestaHandler
    def initialize(id, params)
      @id = id
      @params = params
    end

    def execute
      UpdateFFestaCommand.new(@id, @params).execute
    end
  end
end
