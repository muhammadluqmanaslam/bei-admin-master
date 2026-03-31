require 'rails_helper'

RSpec.describe "project_task_groups/index", type: :view do
  before(:each) do
    assign(:project_task_groups, [
      ProjectTaskGroup.create!(
        ProjectTemplate: nil,
        name: "Name"
      ),
      ProjectTaskGroup.create!(
        ProjectTemplate: nil,
        name: "Name"
      )
    ])
  end

  it "renders a list of project_task_groups" do
    render
    assert_select "tr>td", text: nil.to_s, count: 2
    assert_select "tr>td", text: "Name".to_s, count: 2
  end
end
