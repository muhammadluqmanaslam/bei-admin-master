module EmployeeNotesHelper

  def find_username(user_id)
    begin
      @users.detect{|user| user.id == user_id.to_i}&.username if user_id.present?
    rescue
      return ""
    end
  end

end