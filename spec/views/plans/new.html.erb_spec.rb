require 'rails_helper'

RSpec.describe "plans/new", type: :view do
  before(:each) do
    assign(:plan, Plan.new(
      client_name: "MyString",
      legal_plan_name: "MyString",
      plan_type: "MyString",
      admin_type: "MyString"
    ))
  end

  it "renders new plan form" do
    render

    assert_select "form[action=?][method=?]", plans_path, "post" do

      assert_select "input[name=?]", "plan[client_name]"

      assert_select "input[name=?]", "plan[legal_plan_name]"

      assert_select "input[name=?]", "plan[plan_type]"

      assert_select "input[name=?]", "plan[admin_type]"
    end
  end
end
