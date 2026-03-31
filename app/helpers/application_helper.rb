module ApplicationHelper

  include Pagy::Frontend

  def pretty_boolean(bool)
    if [true, 'true', 'yes', 'success'].include?(bool)
      "<span class='badge badge-success'>#{bool}</span>"
    else
      "<span class='badge badge-danger'>#{bool}</span>"
    end.html_safe
  end

  def flash_class(level)
    case level.to_sym
      when :notice then 'alert alert-info'
      when :success then 'alert alert-success'
      when :error then 'alert alert-danger'
      when :alert then 'alert alert-warning'
    end
	end

	def nav_class_active(link_path)
    link_path.include?("project") ? "project-dropdown" : ""
	end

	def count
		@count = 0
	end

	def find_task_color(task)
		if task.casecmp("Plan Review")==0
			return "font-size:0.78rem !important; background-color: #e5e0ec;"
		elsif task.casecmp("Data Preparation")==0
			return "font-size:0.78rem !important; background-color: #b5f0ba;"
		elsif task.casecmp("Contributions")==0
			return "font-size:0.78rem !important; background-color: #bcb176;"
		elsif task.casecmp("Compliance Testing")==0
			return "font-size:0.78rem !important; background-color: #a0a2bc;"
		elsif task.casecmp("Form 5500")==0
			return "font-size:0.78rem !important; background-color: #e2ead1;"
		elsif task.casecmp("Prepare Annual Report")==0
			return "font-size:0.78rem !important; background-color: #dceff4;"
		elsif task.casecmp("Client Communication")==0
			return "font-size:0.78rem !important; background-color: #bcbcb4;"
		elsif task.casecmp("Project Review")==0
			return "font-size:0.78rem !important; background-color: #9eb384;"
		elsif task.casecmp("Group")==0
			return "font-size:0.78rem !important; background-color: #bca094;"
		elsif task.casecmp("Data Collection")==0
			return "font-size:0.78rem !important; background-color: #cfce72;"
		elsif task.casecmp("Custom")==0
			return "font-size:0.78rem !important; background-color: #a9a977;"
		else
			return "background-color: #9FE2BF; "
		end
	end

	def is_active_drawer_right(actions)
		if actions.class == Array
			actions.each do |x|
				if request.url.include?(x)
					return "drawer_left_active"
				end
			end
		else
			request.fullpath.include?("?") ? present_url = request.url.split("?")[0] : present_url = request.url
			present_url.include?(actions) ? "drawer_left_active" : ""
		end
	end

	def is_active(actions)
		if actions.class == Array
			actions.each do |x|
				if request.url.include?(x)
					return "active"
				end
			end
		else
			request.fullpath.include?("?") ? present_url = request.url.split("?")[0] : present_url = request.url
			present_url.include?(actions) ? "active" : ""
		end
	end

	def find_username(id)
		User.find_by(id: id)&.username
	end

	def compare_original_path
		( request.original_fullpath.include?("users") || request.original_fullpath.include?("secure_files")   || request.original_fullpath.include?("view_requests") )
	end

end
