require 'rails_helper'

RSpec.describe "bei_employees/edit", type: :view do
  before(:each) do
    @bei_employee = assign(:bei_employee, BeiEmployee.create!(
      string: "",
      string: "",
      string: "",
      string: "",
      string: "",
      string: "",
      boolean: ""
    ))
  end

  it "renders the edit bei_employee form" do
    render

    assert_select "form[action=?][method=?]", bei_employee_path(@bei_employee), "post" do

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
