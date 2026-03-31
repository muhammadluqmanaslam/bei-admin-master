require 'rails_helper'

RSpec.describe "master_projects/new", type: :view do
  before(:each) do
    assign(:master_project, MasterProject.new(
      project_type: "MyString",
      template_name: "MyString"
    ))
  end

  it "renders new master_project form" do
    render

    assert_select "form[action=?][method=?]", master_projects_path, "post" do

      assert_select "input[name=?]", "master_project[project_type]"

      assert_select "input[name=?]", "master_project[template_name]"
    end
  end
end
