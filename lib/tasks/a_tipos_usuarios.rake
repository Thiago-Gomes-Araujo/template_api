namespace :a_tipos_usuarios do
  desc "POPULA A TABELA TIPOS_USUARIOS COM TIPOS DE USUÁRIOS"
  task seed: :environment do
    tipos_usuarios = [
      'ADMINISTRADOR',
      'COMUM'
    ]

    tipos_usuarios.each do |tipo|
      ATipoUsuario.find_or_create_by!(descricao: tipo) do |t|
        t.created_by = 'SEED'
        t.updated_by = 'SEED'
      end
    end

    puts "✅ TABELA TIPOS_USUARIOS POPULADA COM SUCESSO!"
  end
end
