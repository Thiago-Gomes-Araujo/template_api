class CreateATiposUsuarios < ActiveRecord::Migration[8.0]
  def up
    return if table_exists?(:a_tipos_usuarios)

    create_table :a_tipos_usuarios do |t|

      t.string :descricao


      # Campos adicionais
      t.string :created_by
      t.string :updated_by
      t.datetime :deleted_at

      t.timestamps
    end
  end

  def down
    drop_table :a_tipos_usuarios if table_exists?(:a_tipos_usuarios)
  end
end
