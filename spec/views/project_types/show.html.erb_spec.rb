require 'rails_helper'

RSpec.describe "project_types/show", type: :view do
  before(:each) do
    @project_type = assign(:project_type, ProjectType.create!(
      type: "Type"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/Type/)
  end
end
