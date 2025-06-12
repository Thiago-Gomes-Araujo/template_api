module APapels
  class CreateAPapelHandler
    def execute(command)
      record = ::APapel.new(command.params)

      if record.save
        Result.success(record, 201)
      else
        Result.failure(record.errors.full_messages.to_sentence, 422)
      end
    end
  end
end
