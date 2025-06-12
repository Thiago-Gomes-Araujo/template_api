class CreateAAtleticas < ActiveRecord::Migration[8.0]
  def up
    return if table_exists?(:a_atleticas)

    create_table :a_atleticas do |t|

      t.string :nome_atletica

      t.string :descricao

      t.string :ano_criacao

      t.string :faculdade

      t.references :g_cidade


      # Campos adicionais
      t.string :created_by
      t.string :updated_by
      t.datetime :deleted_at

      t.timestamps
    end
  end

  def down
    drop_table :a_atleticas if table_exists?(:a_atleticas)
  end
end
