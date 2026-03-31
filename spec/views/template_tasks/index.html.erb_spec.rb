require 'rails_helper'

RSpec.describe "template_tasks/index", type: :view do
  before(:each) do
    assign(:template_tasks, [
      TemplateTask.create!(
        name: "Name"
      ),
      TemplateTask.create!(
        name: "Name"
      )
    ])
  end

  it "renders a list of template_tasks" do
    render
    assert_select "tr>td", text: "Name".to_s, count: 2
  end
end
