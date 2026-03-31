require 'rails_helper'

RSpec.describe "project_task_groups/show", type: :view do
  before(:each) do
    @project_task_group = assign(:project_task_group, ProjectTaskGroup.create!(
      ProjectTemplate: nil,
      name: "Name"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(//)
    expect(rendered).to match(/Name/)
  end
end
