require 'rails_helper'

RSpec.describe "project_task_groups/edit", type: :view do
  before(:each) do
    @project_task_group = assign(:project_task_group, ProjectTaskGroup.create!(
      ProjectTemplate: nil,
      name: "MyString"
    ))
  end

  it "renders the edit project_task_group form" do
    render

    assert_select "form[action=?][method=?]", project_task_group_path(@project_task_group), "post" do

      assert_select "input[name=?]", "project_task_group[ProjectTemplate_id]"

      assert_select "input[name=?]", "project_task_group[name]"
    end
  end
end
