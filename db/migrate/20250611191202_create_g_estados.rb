class CreateGEstados < ActiveRecord::Migration[8.0]
  def up
    return if table_exists?(:g_estados)

    create_table :g_estados do |t|

      t.string :descricao

      t.string :uf


      # Campos adicionais
      t.string :created_by
      t.string :updated_by
      t.datetime :deleted_at

      t.timestamps
    end
  end

  def down
    drop_table :g_estados if table_exists?(:g_estados)
  end
end
