class CreateMasterProjects < ActiveRecord::Migration[6.0]
  def change
    create_table :master_projects do |t|
      t.string :project_type
      t.string :template_name

      t.timestamps
    end
  end
end
