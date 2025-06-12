class CreateGCidades < ActiveRecord::Migration[8.0]
  def up
    return if table_exists?(:g_cidades)

    create_table :g_cidades do |t|

      t.string :descricao

      t.references :g_estado


      # Campos adicionais
      t.string :created_by
      t.string :updated_by
      t.datetime :deleted_at

      t.timestamps
    end
  end

  def down
    drop_table :g_cidades if table_exists?(:g_cidades)
  end
end
