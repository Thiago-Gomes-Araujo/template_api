module APapels
  class UpdateAPapelHandler
    def initialize(id, params)
      @id = id
      @params = params
    end

    def execute
      UpdateAPapelCommand.new(@id, @params).execute
    end
  end
end
