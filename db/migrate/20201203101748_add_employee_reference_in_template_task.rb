class AddEmployeeReferenceInTemplateTask < ActiveRecord::Migration[6.0]
  def change
    add_reference :template_tasks,:bei_employee
  end
end
