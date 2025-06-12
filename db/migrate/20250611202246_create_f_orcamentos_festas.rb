class CreateFOrcamentosFestas < ActiveRecord::Migration[8.0]
  def up
    return if table_exists?(:f_orcamentos_festas)

    create_table :f_orcamentos_festas do |t|

      t.string :descricao

      t.integer :quantidade

      t.decimal :valor_unitario

      t.decimal :valor_total

      t.references :f_festa

      t.references :a_atletica


      # Campos adicionais
      t.string :created_by
      t.string :updated_by
      t.datetime :deleted_at

      t.timestamps
    end
  end

  def down
    drop_table :f_orcamentos_festas if table_exists?(:f_orcamentos_festas)
  end
end
