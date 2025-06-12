class CreateFFestas < ActiveRecord::Migration[8.0]
  def up
    return if table_exists?(:f_festas)

    create_table :f_festas do |t|

      t.string :descricao

      t.date :data

      t.references :f_local

      t.references :f_status

      t.references :a_atletica


      # Campos adicionais
      t.string :created_by
      t.string :updated_by
      t.datetime :deleted_at

      t.timestamps
    end
  end

  def down
    drop_table :f_festas if table_exists?(:f_festas)
  end
end
