require 'rails_helper'

RSpec.describe "bei_employees/show", type: :view do
  before(:each) do
    @bei_employee = assign(:bei_employee, BeiEmployee.create!(
      string: "",
      string: "",
      string: "",
      string: "",
      string: "",
      string: "",
      boolean: ""
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(//)
    expect(rendered).to match(//)
    expect(rendered).to match(//)
    expect(rendered).to match(//)
    expect(rendered).to match(//)
    expect(rendered).to match(//)
    expect(rendered).to match(//)
  end
end
