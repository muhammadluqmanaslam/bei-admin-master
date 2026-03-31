require 'rails_helper'

RSpec.describe "plans/show", type: :view do
  before(:each) do
    @plan = assign(:plan, Plan.create!(
      client_name: "Client Name",
      legal_plan_name: "Legal Plan Name",
      plan_type: "Plan Type",
      admin_type: "Admin Type"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/Client Name/)
    expect(rendered).to match(/Legal Plan Name/)
    expect(rendered).to match(/Plan Type/)
    expect(rendered).to match(/Admin Type/)
  end
end
