class GPessoa < ApplicationRecord
  include SoftDeletable
  include AAtleticaScopable

  belongs_to :user
  belongs_to :a_atletica

  attr_accessor :user_email, :user_password, :user_nome_completo, :user_telefone, :user_cpf, :user_a_tipo_usuario_id, :user_a_papel_id

  before_validation :build_user_from_attrs, on: :create

  private

  def build_user_from_attrs
    return if user.present?

    self.user = User.new(
      email: user_email,
      password: user_password,
      nome_completo: user_nome_completo,
      telefone: user_telefone,
      cpf: user_cpf,
      a_tipo_usuario_id: user_a_tipo_usuario_id,
      a_papel_id: user_a_papel_id
    )
  end
end
