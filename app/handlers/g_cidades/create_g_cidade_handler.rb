module GCidades
  class CreateGCidadeHandler
    def execute(command)
      record = ::GCidade.new(command.params)

      if record.save
        Result.success(record, 201)
      else
        Result.failure(record.errors.full_messages.to_sentence, 422)
      end
    end
  end
end
