require 'rails_helper'

RSpec.describe "master_task_groups/edit", type: :view do
  before(:each) do
    @master_task_group = assign(:master_task_group, MasterTaskGroup.create!(
      name: "MyString"
    ))
  end

  it "renders the edit master_task_group form" do
    render

    assert_select "form[action=?][method=?]", master_task_group_path(@master_task_group), "post" do

      assert_select "input[name=?]", "master_task_group[name]"
    end
  end
end
