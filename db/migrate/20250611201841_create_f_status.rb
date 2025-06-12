
class CreateFStatus < ActiveRecord::Migration[8.0]
  def up
    return if table_exists?(:f_status)

    create_table :f_status do |t|

      t.string :descricao


      # Campos adicionais
      t.string :created_by
      t.string :updated_by
      t.datetime :deleted_at

      t.timestamps
    end
  end

  def down
    drop_table :f_status if table_exists?(:f_status)
  end
end
