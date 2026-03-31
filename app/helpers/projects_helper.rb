module ProjectsHelper

  def find_project(subcategory_id)
    begin
      @project_types.detect{|project| project.id == subcategory_id.to_i}.name
    rescue
    end
  end

end
