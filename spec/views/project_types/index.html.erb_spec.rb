require 'rails_helper'

RSpec.describe "project_types/index", type: :view do
  before(:each) do
    assign(:project_types, [
      ProjectType.create!(
        type: "Type"
      ),
      ProjectType.create!(
        type: "Type"
      )
    ])
  end

  it "renders a list of project_types" do
    render
    assert_select "tr>td", text: "Type".to_s, count: 2
  end
end
