module FLocais
  class CreateFLocalHandler
    def execute(command)
      record = ::FLocal.new(command.params)

      if record.save
        Result.success(record, 201)
      else
        Result.failure(record.errors.full_messages.to_sentence, 422)
      end
    end
  end
end
