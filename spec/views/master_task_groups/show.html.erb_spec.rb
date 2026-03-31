require 'rails_helper'

RSpec.describe "master_task_groups/show", type: :view do
  before(:each) do
    @master_task_group = assign(:master_task_group, MasterTaskGroup.create!(
      name: "Name"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/Name/)
  end
end
