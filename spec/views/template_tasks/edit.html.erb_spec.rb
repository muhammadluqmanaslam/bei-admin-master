require 'rails_helper'

RSpec.describe "template_tasks/edit", type: :view do
  before(:each) do
    @template_task = assign(:template_task, TemplateTask.create!(
      name: "MyString"
    ))
  end

  it "renders the edit template_task form" do
    render

    assert_select "form[action=?][method=?]", template_task_path(@template_task), "post" do

      assert_select "input[name=?]", "template_task[name]"
    end
  end
end
