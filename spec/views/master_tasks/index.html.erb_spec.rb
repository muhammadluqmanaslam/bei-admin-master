require 'rails_helper'

RSpec.describe "master_tasks/index", type: :view do
  before(:each) do
    assign(:master_tasks, [
      MasterTask.create!(
        master_task_group: nil,
        task_name: "Task Name"
      ),
      MasterTask.create!(
        master_task_group: nil,
        task_name: "Task Name"
      )
    ])
  end

  it "renders a list of master_tasks" do
    render
    assert_select "tr>td", text: nil.to_s, count: 2
    assert_select "tr>td", text: "Task Name".to_s, count: 2
  end
end
