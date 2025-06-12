namespace :a_papeis do
  desc "POPULA A TABELA TIPOS_USUARIOS COM TIPOS DE USUÁRIOS"
  task seed: :environment do
    tipos_usuarios = [
      'ADMINISTRADOR',
      'ADMINISTRADOR_ATLETICA'
    ]

    tipos_usuarios.each do |tipo|
      APapel.find_or_create_by!(descricao: tipo) do |t|
        t.created_by = 'SEED'
        t.updated_by = 'SEED'
      end
    end

    puts "✅ TABELA PAPEIS POPULADA COM SUCESSO!"
  end
end
