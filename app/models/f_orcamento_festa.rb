class FOrcamentoFesta < ApplicationRecord
  include SoftDeletable
  include AAtleticaScopable

  belongs_to :f_festa
  belongs_to :a_atletica



  # before_save :calcular_valor_total

  private

  # def calcular_valor_total
  #   self.valor_total = quantidade.to_i * valor_unitario.to_f
  # end

end




