class RenameAddressTypeFields < ActiveRecord::Migration[6.0]
  def change
    remove_reference :addresses,:general
    rename_column :address_types,:task_name,:address_type
    rename_column :clients,:client_name,:name
    rename_column :tasks,:flag,:begin_task
  end
end
