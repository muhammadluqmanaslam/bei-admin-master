require 'rails_helper'

RSpec.describe "master_task_groups/new", type: :view do
  before(:each) do
    assign(:master_task_group, MasterTaskGroup.new(
      name: "MyString"
    ))
  end

  it "renders new master_task_group form" do
    render

    assert_select "form[action=?][method=?]", master_task_groups_path, "post" do

      assert_select "input[name=?]", "master_task_group[name]"
    end
  end
end
