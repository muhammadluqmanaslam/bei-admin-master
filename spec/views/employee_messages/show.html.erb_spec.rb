require 'rails_helper'

RSpec.describe "employee_messages/show", type: :view do
  before(:each) do
    @employee_message = assign(:employee_message, EmployeeMessage.create!(
      employee_message: "Employee Message",
      ref_obj: "Ref Obj",
      ref_id: 2,
      message: "Message",
      modified_by: "Modified By",
      receiver: "Receiver"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/Employee Message/)
    expect(rendered).to match(/Ref Obj/)
    expect(rendered).to match(/2/)
    expect(rendered).to match(/Message/)
    expect(rendered).to match(/Modified By/)
    expect(rendered).to match(/Receiver/)
  end
end
