module GCidades
  class CreateGCidadeCommand
    attr_reader :params

    def self.new(params)
      required_keys = [:descricao, :g_estado]

      missing_keys = required_keys.select { |key| params[key].blank? }
      unless missing_keys.empty?
        return Result.failure("Parâmetros ausentes: #{missing_keys.join(', ')}", 400)
      end

      super(params)
    end

    def initialize(params)
      @params = params
    end
  end
end
