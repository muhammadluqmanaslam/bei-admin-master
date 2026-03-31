class RenameAddressTypeAndDropTable < ActiveRecord::Migration[6.0]
  def change
    drop_table :task_items
    drop_table :generals
  end
end
