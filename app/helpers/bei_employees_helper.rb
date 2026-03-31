module BeiEmployeesHelper

  def find_employee(subcategory_id)
    begin
      @security_roles.detect{|emp| emp.id == subcategory_id.to_i}&.name if subcategory_id.present?
    rescue
    end
  end

  def employee_show
    if action_name == "new" || action_name == "create"
      return "Create Employee"
    else
      return "Update Employee"
    end
  end

end
