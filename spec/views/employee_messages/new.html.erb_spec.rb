require 'rails_helper'

RSpec.describe "employee_messages/new", type: :view do
  before(:each) do
    assign(:employee_message, EmployeeMessage.new(
      employee_message: "MyString",
      ref_obj: "MyString",
      ref_id: 1,
      message: "MyString",
      modified_by: "MyString",
      receiver: "MyString"
    ))
  end

  it "renders new employee_message form" do
    render

    assert_select "form[action=?][method=?]", employee_messages_path, "post" do

      assert_select "input[name=?]", "employee_message[employee_message]"

      assert_select "input[name=?]", "employee_message[ref_obj]"

      assert_select "input[name=?]", "employee_message[ref_id]"

      assert_select "input[name=?]", "employee_message[message]"

      assert_select "input[name=?]", "employee_message[modified_by]"

      assert_select "input[name=?]", "employee_message[receiver]"
    end
  end
end
