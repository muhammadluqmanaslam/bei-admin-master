require 'rails_helper'

RSpec.describe "master_tasks/show", type: :view do
  before(:each) do
    @master_task = assign(:master_task, MasterTask.create!(
      master_task_group: nil,
      task_name: "Task Name"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(//)
    expect(rendered).to match(/Task Name/)
  end
end
