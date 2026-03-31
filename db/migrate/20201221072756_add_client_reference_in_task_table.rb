class AddClientReferenceInTaskTable < ActiveRecord::Migration[6.0]
  def change
    add_reference :tasks, :client
  end
end
