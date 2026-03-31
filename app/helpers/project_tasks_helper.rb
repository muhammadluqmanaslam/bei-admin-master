module ProjectTasksHelper

	def find_confirmation_type(subcategory_id)
		@confirmation_types ||= SubCategory.confirmation_types
		begin
			@confirmation_types.detect{|confirmation_type|confirmation_type.id == subcategory_id.to_i}&.name if subcategory_id.present?
		rescue
		end
	end

	def find_workqueue(subcategory_id)
		@workqueues ||= SubCategory.workqueues
		begin
			@workqueues.detect{|workqueue|workqueue.id == subcategory_id.to_i}&.name if subcategory_id.present?
		rescue
		end
	end

end
