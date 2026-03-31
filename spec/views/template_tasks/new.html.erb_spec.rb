require 'rails_helper'

RSpec.describe "template_tasks/new", type: :view do
  before(:each) do
    assign(:template_task, TemplateTask.new(
      name: "MyString"
    ))
  end

  it "renders new template_task form" do
    render

    assert_select "form[action=?][method=?]", template_tasks_path, "post" do

      assert_select "input[name=?]", "template_task[name]"
    end
  end
end
