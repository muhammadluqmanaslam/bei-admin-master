require 'rails_helper'

RSpec.describe "plans/index", type: :view do
  before(:each) do
    assign(:plans, [
      Plan.create!(
        client_name: "Client Name",
        legal_plan_name: "Legal Plan Name",
        plan_type: "Plan Type",
        admin_type: "Admin Type"
      ),
      Plan.create!(
        client_name: "Client Name",
        legal_plan_name: "Legal Plan Name",
        plan_type: "Plan Type",
        admin_type: "Admin Type"
      )
    ])
  end

  it "renders a list of plans" do
    render
    assert_select "tr>td", text: "Client Name".to_s, count: 2
    assert_select "tr>td", text: "Legal Plan Name".to_s, count: 2
    assert_select "tr>td", text: "Plan Type".to_s, count: 2
    assert_select "tr>td", text: "Admin Type".to_s, count: 2
  end
end
