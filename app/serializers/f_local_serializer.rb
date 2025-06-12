class FLocalSerializer < ActiveModel::Serializer
  attributes :id, :descricao, :cep, :rua, :bairro, :numero
  belongs_to :a_atletica
  belongs_to :g_cidade
end
