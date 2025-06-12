namespace :f_status do
  desc "POPULA A TABELA F_STATUS COM OS STATUS PADRÕES"
  task seed: :environment do
    status = [
      'PENDENTE',
      'ADIADA',
      'CANCELADA',
      'CONCLUIDA'
    ]

    status.each do |desc|
      FStatus.find_or_create_by!(descricao: desc) do |s|
        s.created_by = 'SEED'
        s.updated_by = 'SEED'
      end
    end

    puts "✅ TABELA F_STATUS POPULADA COM SUCESSO!"
  end
end
