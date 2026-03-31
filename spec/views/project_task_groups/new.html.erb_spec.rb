require 'rails_helper'

RSpec.describe "project_task_groups/new", type: :view do
  before(:each) do
    assign(:project_task_group, ProjectTaskGroup.new(
      ProjectTemplate: nil,
      name: "MyString"
    ))
  end

  it "renders new project_task_group form" do
    render

    assert_select "form[action=?][method=?]", project_task_groups_path, "post" do

      assert_select "input[name=?]", "project_task_group[ProjectTemplate_id]"

      assert_select "input[name=?]", "project_task_group[name]"
    end
  end
end
