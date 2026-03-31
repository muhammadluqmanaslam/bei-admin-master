require 'rails_helper'

RSpec.describe "master_projects/show", type: :view do
  before(:each) do
    @master_project = assign(:master_project, MasterProject.create!(
      project_type: "Project Type",
      template_name: "Template Name"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/Project Type/)
    expect(rendered).to match(/Template Name/)
  end
end
