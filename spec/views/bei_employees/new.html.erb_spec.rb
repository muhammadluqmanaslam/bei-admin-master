require 'rails_helper'

RSpec.describe "bei_employees/new", type: :view do
  before(:each) do
    assign(:bei_employee, BeiEmployee.new(
      string: "",
      string: "",
      string: "",
      string: "",
      string: "",
      string: "",
      boolean: ""
    ))
  end

  it "renders new bei_employee form" do
    render

    assert_select "form[action=?][method=?]", bei_employees_path, "post" do

      assert_select "input[name=?]", "bei_employee[string]"

      assert_select "input[name=?]", "bei_employee[string]"

      assert_select "input[name=?]", "bei_employee[string]"

      assert_select "input[name=?]", "bei_employee[string]"

      assert_select "input[name=?]", "bei_employee[string]"

      assert_select "input[name=?]", "bei_employee[string]"

      assert_select "input[name=?]", "bei_employee[boolean]"
    end
  end
end
