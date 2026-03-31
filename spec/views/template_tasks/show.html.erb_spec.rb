require 'rails_helper'

RSpec.describe "template_tasks/show", type: :view do
  before(:each) do
    @template_task = assign(:template_task, TemplateTask.create!(
      name: "Name"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/Name/)
  end
end
