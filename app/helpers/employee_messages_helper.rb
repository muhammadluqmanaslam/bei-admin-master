module EmployeeMessagesHelper

  def find_receiver_name(receiver_id)
    begin
      @receivers.detect{|employee| employee.id == receiver_id.to_i}&.username if receiver_id.present?
    rescue
      return ""
    end
  end

end
