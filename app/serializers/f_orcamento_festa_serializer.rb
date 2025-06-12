class FOrcamentoFestaSerializer < ActiveModel::Serializer
  attributes :id, :descricao, :quantidade, :valor_unitario, :valor_total
  belongs_to :f_festa
  belongs_to :a_atletica
end
