require 'rails_helper'

RSpec.describe "bei_employees/index", type: :view do
  before(:each) do
    assign(:bei_employees, [
      BeiEmployee.create!(
        string: "",
        string: "",
        string: "",
        string: "",
        string: "",
        string: "",
        boolean: ""
      ),
      BeiEmployee.create!(
        string: "",
        string: "",
        string: "",
        string: "",
        string: "",
        string: "",
        boolean: ""
      )
    ])
  end

  it "renders a list of bei_employees" do
    render
    assert_select "tr>td", text: "".to_s, count: 2
    assert_select "tr>td", text: "".to_s, count: 2
    assert_select "tr>td", text: "".to_s, count: 2
    assert_select "tr>td", text: "".to_s, count: 2
    assert_select "tr>td", text: "".to_s, count: 2
    assert_select "tr>td", text: "".to_s, count: 2
    assert_select "tr>td", text: "".to_s, count: 2
  end
end
