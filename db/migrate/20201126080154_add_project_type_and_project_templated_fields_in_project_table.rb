class AddProjectTypeAndProjectTemplatedFieldsInProjectTable < ActiveRecord::Migration[6.0]

  def change
    add_column :projects, :project_type, :string
    add_reference :projects, :project_template
    remove_column :projects, :name
    add_reference :projects, :plan
  end

end
