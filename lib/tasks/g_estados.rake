namespace :g_estados do
  desc "POPULA A TABELA G_ESTADOS COM OS ESTADOS BRASILEIROS"
  task seed: :environment do
    estados = [
      { descricao: 'ACRE', uf: 'AC' },
      { descricao: 'ALAGOAS', uf: 'AL' },
      { descricao: 'AMAPÁ', uf: 'AP' },
      { descricao: 'AMAZONAS', uf: 'AM' },
      { descricao: 'BAHIA', uf: 'BA' },
      { descricao: 'CEARÁ', uf: 'CE' },
      { descricao: 'DISTRITO FEDERAL', uf: 'DF' },
      { descricao: 'ESPÍRITO SANTO', uf: 'ES' },
      { descricao: 'GOIÁS', uf: 'GO' },
      { descricao: 'MARANHÃO', uf: 'MA' },
      { descricao: 'MATO GROSSO', uf: 'MT' },
      { descricao: 'MATO GROSSO DO SUL', uf: 'MS' },
      { descricao: 'MINAS GERAIS', uf: 'MG' },
      { descricao: 'PARÁ', uf: 'PA' },
      { descricao: 'PARAÍBA', uf: 'PB' },
      { descricao: 'PARANÁ', uf: 'PR' },
      { descricao: 'PERNAMBUCO', uf: 'PE' },
      { descricao: 'PIAUÍ', uf: 'PI' },
      { descricao: 'RIO DE JANEIRO', uf: 'RJ' },
      { descricao: 'RIO GRANDE DO NORTE', uf: 'RN' },
      { descricao: 'RIO GRANDE DO SUL', uf: 'RS' },
      { descricao: 'RONDÔNIA', uf: 'RO' },
      { descricao: 'RORAIMA', uf: 'RR' },
      { descricao: 'SANTA CATARINA', uf: 'SC' },
      { descricao: 'SÃO PAULO', uf: 'SP' },
      { descricao: 'SERGIPE', uf: 'SE' },
      { descricao: 'TOCANTINS', uf: 'TO' }
    ]

    estados.each do |estado|
      GEstado.find_or_create_by!(uf: estado[:uf]) do |e|
        e.descricao = estado[:descricao]
        e.created_by = 'SEED'
        e.updated_by = 'SEED'
      end
    end

    puts "✅ TABELA G_ESTADOS POPULADA COM SUCESSO!"
  end
end
