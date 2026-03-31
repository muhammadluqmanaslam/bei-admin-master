require 'rails_helper'

RSpec.describe "master_task_groups/index", type: :view do
  before(:each) do
    assign(:master_task_groups, [
      MasterTaskGroup.create!(
        name: "Name"
      ),
      MasterTaskGroup.create!(
        name: "Name"
      )
    ])
  end

  it "renders a list of master_task_groups" do
    render
    assert_select "tr>td", text: "Name".to_s, count: 2
  end
end
