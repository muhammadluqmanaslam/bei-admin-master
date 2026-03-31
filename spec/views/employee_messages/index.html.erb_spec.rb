require 'rails_helper'

RSpec.describe "employee_messages/index", type: :view do
  before(:each) do
    assign(:employee_messages, [
      EmployeeMessage.create!(
        employee_message: "Employee Message",
        ref_obj: "Ref Obj",
        ref_id: 2,
        message: "Message",
        modified_by: "Modified By",
        receiver: "Receiver"
      ),
      EmployeeMessage.create!(
        employee_message: "Employee Message",
        ref_obj: "Ref Obj",
        ref_id: 2,
        message: "Message",
        modified_by: "Modified By",
        receiver: "Receiver"
      )
    ])
  end

  it "renders a list of employee_messages" do
    render
    assert_select "tr>td", text: "Employee Message".to_s, count: 2
    assert_select "tr>td", text: "Ref Obj".to_s, count: 2
    assert_select "tr>td", text: 2.to_s, count: 2
    assert_select "tr>td", text: "Message".to_s, count: 2
    assert_select "tr>td", text: "Modified By".to_s, count: 2
    assert_select "tr>td", text: "Receiver".to_s, count: 2
  end
end
