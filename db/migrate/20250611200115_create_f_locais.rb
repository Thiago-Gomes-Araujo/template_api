class CreateFLocais < ActiveRecord::Migration[8.0]
  def up
    return if table_exists?(:f_locais)

    create_table :f_locais do |t|

      t.string :descricao

      t.string :cep

      t.string :rua

      t.string :bairro

      t.string :numero

      t.integer :capacidade

      t.references :a_atletica

      t.references :g_cidade


      # Campos adicionais
      t.string :created_by
      t.string :updated_by
      t.datetime :deleted_at

      t.timestamps
    end
  end

  def down
    drop_table :f_locais if table_exists?(:f_locais)
  end
end
