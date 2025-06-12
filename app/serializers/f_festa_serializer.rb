class FFestaSerializer < ActiveModel::Serializer
  include Rails.application.routes.url_helpers

  attributes :id, :descricao, :data, :capa_url,
             :valor_total_orcamento,
             :preco_minimo_ingresso,
             :preco_medio_ingresso,
             :preco_maximo_ingresso,
             :lucro_minimo,
             :lucro_medio,
             :lucro_maximo,
             :porcentagem_lucro_minimo,
             :porcentagem_lucro_medio,
             :porcentagem_lucro_maximo

  belongs_to :f_local
  belongs_to :f_status
  belongs_to :a_atletica
  has_many :f_orcamentos_festas

  def capa_url
    if object.capa.attached?
      rails_blob_url(object.capa, host: 'localhost:3000')
    end
  end

  def valor_total_orcamento
    @valor_total ||= object.f_orcamentos_festas.sum(:valor_total).to_f
  end

  def capacidade
    object.f_local&.capacidade.to_f.nonzero? || 1.0
  end

  def preco_minimo_ingresso
    ((valor_total_orcamento * 1.5) / capacidade).round(2)
  end

  def preco_medio_ingresso
    ((valor_total_orcamento * 1.7) / capacidade).round(2)
  end

  def preco_maximo_ingresso
    ((valor_total_orcamento * 2.0) / capacidade).round(2)
  end

  def lucro_minimo
    ((preco_minimo_ingresso * capacidade) - valor_total_orcamento).round(2)
  end

  def lucro_medio
    ((preco_medio_ingresso * capacidade) - valor_total_orcamento).round(2)
  end

  def lucro_maximo
    ((preco_maximo_ingresso * capacidade) - valor_total_orcamento).round(2)
  end

  def porcentagem_lucro_minimo
    return 0 if valor_total_orcamento.zero?
    ((lucro_minimo / valor_total_orcamento) * 100).round(1)
  end

  def porcentagem_lucro_medio
    return 0 if valor_total_orcamento.zero?
    ((lucro_medio / valor_total_orcamento) * 100).round(1)
  end

  def porcentagem_lucro_maximo
    return 0 if valor_total_orcamento.zero?
    ((lucro_maximo / valor_total_orcamento) * 100).round(1)
  end
end
