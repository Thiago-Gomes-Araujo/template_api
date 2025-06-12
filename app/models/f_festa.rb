class FFesta < ApplicationRecord
  include SoftDeletable
  include AAtleticaScopable

  has_many :f_orcamentos_festas, dependent: :destroy
  belongs_to :a_atletica
  belongs_to :f_status
  belongs_to :f_local
  has_one_attached :capa
end

