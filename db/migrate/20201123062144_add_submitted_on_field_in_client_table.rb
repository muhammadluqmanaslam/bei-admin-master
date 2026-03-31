class AddSubmittedOnFieldInClientTable < ActiveRecord::Migration[6.0]
  def change
    add_column :clients, :submitted_on, :date
  end
end
