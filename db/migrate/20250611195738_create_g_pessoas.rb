class CreateGPessoas < ActiveRecord::Migration[8.0]
  def up
    return if table_exists?(:g_pessoas)

    create_table :g_pessoas do |t|

      t.references :user

      t.references :a_atletica

      t.boolean :associado, default: true, null: false


      # Campos adicionais
      t.string :created_by
      t.string :updated_by
      t.datetime :deleted_at

      t.timestamps
    end
  end

  def down
    drop_table :g_pessoas if table_exists?(:g_pessoas)
  end
end
