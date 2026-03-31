require 'rails_helper'

RSpec.describe "master_projects/index", type: :view do
  before(:each) do
    assign(:master_projects, [
      MasterProject.create!(
        project_type: "Project Type",
        template_name: "Template Name"
      ),
      MasterProject.create!(
        project_type: "Project Type",
        template_name: "Template Name"
      )
    ])
  end

  it "renders a list of master_projects" do
    render
    assert_select "tr>td", text: "Project Type".to_s, count: 2
    assert_select "tr>td", text: "Template Name".to_s, count: 2
  end
end
