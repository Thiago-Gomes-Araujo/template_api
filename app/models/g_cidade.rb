class GCidade < ApplicationRecord
  include SoftDeletable

  belongs_to :g_estado
  has_many :a_atleticas
end
