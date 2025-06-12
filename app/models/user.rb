class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  belongs_to :a_tipo_usuario
  belongs_to :a_papel
  has_one :g_pessoa

  def generate_reset_password_token!
    self.reset_password_token = SecureRandom.hex(8)
    self.reset_password_sent_at = Time.current
    save! 
  end

  def a_atletica
    g_pessoa&.c_empresa_id
  end
end
