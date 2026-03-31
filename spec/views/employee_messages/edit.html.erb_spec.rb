require 'rails_helper'

RSpec.describe "employee_messages/edit", type: :view do
  before(:each) do
    @employee_message = assign(:employee_message, EmployeeMessage.create!(
      employee_message: "MyString",
      ref_obj: "MyString",
      ref_id: 1,
      message: "MyString",
      modified_by: "MyString",
      receiver: "MyString"
    ))
  end

  it "renders the edit employee_message form" do
    render

    assert_select "form[action=?][method=?]", employee_message_path(@employee_message), "post" do

      assert_select "input[name=?]", "employee_message[employee_message]"

      assert_select "input[name=?]", "employee_message[ref_obj]"

      assert_select "input[name=?]", "employee_message[ref_id]"

      assert_select "input[name=?]", "employee_message[message]"

      assert_select "input[name=?]", "employee_message[modified_by]"

      assert_select "input[name=?]", "employee_message[receiver]"
    end
  end
end
