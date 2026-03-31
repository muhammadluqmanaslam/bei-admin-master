module PlansHelper

  def find_admin_type(subcategory_id)
    begin
      @admin_types.detect{|plan| plan.id == subcategory_id.to_i}&.name if subcategory_id.present?
    rescue
    end
  end

  def find_plan_type(subcategory_id)
    begin
      @plan_types.detect{|plan| plan.id == subcategory_id.to_i }&.name if subcategory_id.present?
    rescue
    end
  end

  def find_plan_status(subcategory_id)
    begin
      @plan_statuses.detect{|plan| plan.id == subcategory_id.to_i }&.name if subcategory_id.present?
    rescue
    end
  end

end
