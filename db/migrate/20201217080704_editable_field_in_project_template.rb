class EditableFieldInProjectTemplate < ActiveRecord::Migration[6.0]

  def change
    add_column :project_templates ,:editable,:boolean,default: :true
    add_column :projects, :data_collection,:boolean,default: :false
  end

end
