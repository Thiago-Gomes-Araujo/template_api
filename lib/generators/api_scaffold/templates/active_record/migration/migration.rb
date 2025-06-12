class Create<%= plural_name.camelize %> < ActiveRecord::Migration[<%= Rails::VERSION::MAJOR %>.<%= Rails::VERSION::MINOR %>]
  def up
    return if table_exists?(:<%= table_name %>)

    create_table :<%= table_name %> do |t|
<% attributes.each do |attribute| %>
      t.<%= attribute.type %> :<%= attribute.name %>
<% end %>

      # Campos adicionais
      t.string :created_by
      t.string :updated_by
      t.datetime :deleted_at

      t.timestamps
    end
  end

  def down
    drop_table :<%= table_name %> if table_exists?(:<%= table_name %>)
  end
end
