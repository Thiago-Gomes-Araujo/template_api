class GPessoaSerializer < ActiveModel::Serializer
  attributes :id, :associado
  belongs_to :user
  belongs_to :a_atletica
end
