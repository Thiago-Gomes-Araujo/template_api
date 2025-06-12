class AAtleticaSerializer < ActiveModel::Serializer
  include Rails.application.routes.url_helpers

  attributes :id, :nome_atletica, :descricao, :ano_criacao, :faculdade, :logo_url, :g_cidade

  belongs_to :g_cidade

  def g_cidade
    cidade = object.g_cidade
    return nil unless cidade

    {
      id: cidade.id,
      descricao: cidade.descricao,
      g_estado: cidade.g_estado.descricao,
      uf: cidade.g_estado.uf

    }
  end

  def logo_url
    if object.logo.attached?
      rails_blob_url(object.logo, host: 'localhost:3000')
    end
  end
end
