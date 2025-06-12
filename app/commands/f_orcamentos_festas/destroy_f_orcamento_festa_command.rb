module FOrcamentosFestas
  class DestroyFOrcamentoFestaCommand
    attr_reader :id, :record

    def initialize(id)
      @id = id
    end

    def execute
      @record = Festa.find(@id)

      if @record.destroy
        Result.success(@record, 200, "Festa removida com sucesso")
      else
        Result.failure(@record.errors.full_messages.to_sentence, 422)
      end
    rescue ActiveRecord::RecordNotFound
      Result.failure("Registro não encontrado com id #{@id}", 404)
    end
  end
end