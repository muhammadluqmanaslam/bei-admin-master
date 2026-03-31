require 'rails_helper'

RSpec.describe "master_projects/edit", type: :view do
  before(:each) do
    @master_project = assign(:master_project, MasterProject.create!(
      project_type: "MyString",
      template_name: "MyString"
    ))
  end

  it "renders the edit master_project form" do
    render

    assert_select "form[action=?][method=?]", master_project_path(@master_project), "post" do

      assert_select "input[name=?]", "master_project[project_type]"

      assert_select "input[name=?]", "master_project[template_name]"
    end
  end
end
