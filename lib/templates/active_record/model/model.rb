# lib/templates/active_record/model/model.rb
class <%= class_name %> < ApplicationRecord
  include SoftDeletable

<% attributes.reject(&:reference?).each do |attribute| -%>
  # attr_accessor :<%= attribute.name %>
<% end -%>

<% attributes.select(&:reference?).each do |attribute| -%>
  belongs_to :<%= attribute.name %>
<% end -%>
end
