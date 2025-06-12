# app/models/concerns/a_atletica_scopable.rb
module AAtleticaScopable
  extend ActiveSupport::Concern

  included do
    # Aplica o default scope filtrando pelo a_atletica_id da thread pega o current_user
    default_scope { by_atletica }

    # Antes de criar, já atribui o a_atletica_id automático (bizu)
    before_validation :assign_a_atletica_id, on: :create
  end

  class_methods do
    def by_atletica
      eid = Thread.current[:a_atletica_id]

      #Rails.logger.debug("[AAtleticaScopable] Filtrando por a_atletica_id=#{eid}") if Rails.env.development?

      if eid.present? && column_names.include?('a_atletica_id')
        where(a_atletica_id: eid)
      else
        all
      end
    end
  end

  private

  def assign_a_atletica_id
    eid = Thread.current[:a_atletica_id]
    self.a_atletica_id ||= eid if eid.present?
  end
end
