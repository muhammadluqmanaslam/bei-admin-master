require 'rails_helper'

RSpec.describe "master_tasks/edit", type: :view do
  before(:each) do
    @master_task = assign(:master_task, MasterTask.create!(
      master_task_group: nil,
      task_name: "MyString"
    ))
  end

  it "renders the edit master_task form" do
    render

    assert_select "form[action=?][method=?]", master_task_path(@master_task), "post" do

      assert_select "input[name=?]", "master_task[master_task_group_id]"

      assert_select "input[name=?]", "master_task[task_name]"
    end
  end
end
