module ProjectTaskGroupsHelper

  def find_project_type(subcategory_id)
    begin
      @project_types.detect{ |pt| pt.id == subcategory_id.to_i }&.name if subcategory_id.present?
    rescue
    end
  end
end
