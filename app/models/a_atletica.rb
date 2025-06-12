class AAtletica < ApplicationRecord
  include SoftDeletable

  has_many :g_pessoas
  has_many :f_festas_orcamentos
  belongs_to :g_cidade


  has_one_attached :logo
end
