require 'rails_helper'

RSpec.describe "plans/edit", type: :view do
  before(:each) do
    @plan = assign(:plan, Plan.create!(
      client_name: "MyString",
      legal_plan_name: "MyString",
      plan_type: "MyString",
      admin_type: "MyString"
    ))
  end

  it "renders the edit plan form" do
    render

    assert_select "form[action=?][method=?]", plan_path(@plan), "post" do

      assert_select "input[name=?]", "plan[client_name]"

      assert_select "input[name=?]", "plan[legal_plan_name]"

      assert_select "input[name=?]", "plan[plan_type]"

      assert_select "input[name=?]", "plan[admin_type]"
    end
  end
end
