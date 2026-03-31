class ChangeColumnTypesInClientContact < ActiveRecord::Migration[6.0]
  def change
    change_column :clients, :category, 'integer USING CAST(category AS integer)'
    change_column :clients, :status, 'integer USING CAST(status AS integer)'
    change_column :bei_contacts, :profession, 'integer USING CAST(profession AS integer)'
    change_column :bei_employees, :security_role, 'integer USING CAST(security_role AS integer)'
    change_column :plans, :admin_type, 'integer USING CAST(admin_type AS integer)'
    change_column :projects, :project_type, 'integer USING CAST(project_type AS integer)'
    change_column :plans,:plan_type,'integer USING CAST(plan_type AS integer)'
  end
end
