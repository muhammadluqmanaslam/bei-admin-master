require 'rails_helper'

RSpec.describe "project_types/new", type: :view do
  before(:each) do
    assign(:project_type, ProjectType.new(
      type: ""
    ))
  end

  it "renders new project_type form" do
    render

    assert_select "form[action=?][method=?]", project_types_path, "post" do

      assert_select "input[name=?]", "project_type[type]"
    end
  end
end
