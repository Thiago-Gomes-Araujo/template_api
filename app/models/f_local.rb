class FLocal < ApplicationRecord
  include SoftDeletable
  include AAtleticaScopable

  belongs_to :g_cidade
  belongs_to :a_atletica
end
