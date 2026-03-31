require 'rails_helper'

RSpec.describe "project_types/edit", type: :view do
  before(:each) do
    @project_type = assign(:project_type, ProjectType.create!(
      type: ""
    ))
  end

  it "renders the edit project_type form" do
    render

    assert_select "form[action=?][method=?]", project_type_path(@project_type), "post" do

      assert_select "input[name=?]", "project_type[type]"
    end
  end
end
