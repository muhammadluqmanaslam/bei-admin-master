require 'rails_helper'

RSpec.describe "master_tasks/new", type: :view do
  before(:each) do
    assign(:master_task, MasterTask.new(
      master_task_group: nil,
      task_name: "MyString"
    ))
  end

  it "renders new master_task form" do
    render

    assert_select "form[action=?][method=?]", master_tasks_path, "post" do

      assert_select "input[name=?]", "master_task[master_task_group_id]"

      assert_select "input[name=?]", "master_task[task_name]"
    end
  end
end
