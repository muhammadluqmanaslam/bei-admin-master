require 'rails_helper'

RSpec.describe "bei_contacts/index", type: :view do
  before(:each) do
    assign(:bei_contacts, [
      BeiContact.create!(
        prefix: "Prefix",
        first_name: "First Name",
        middle_initial: "Middle Initial",
        last_name: "Last Name",
        suffix: "Suffix",
        salutation: "Salutation",
        client: "Client",
        email: "Email",
        profession: "Profession",
        communication_list: "Communication List"
      ),
      BeiContact.create!(
        prefix: "Prefix",
        first_name: "First Name",
        middle_initial: "Middle Initial",
        last_name: "Last Name",
        suffix: "Suffix",
        salutation: "Salutation",
        client: "Client",
        email: "Email",
        profession: "Profession",
        communication_list: "Communication List"
      )
    ])
  end

  it "renders a list of bei_contacts" do
    render
    assert_select "tr>td", text: "Prefix".to_s, count: 2
    assert_select "tr>td", text: "First Name".to_s, count: 2
    assert_select "tr>td", text: "Middle Initial".to_s, count: 2
    assert_select "tr>td", text: "Last Name".to_s, count: 2
    assert_select "tr>td", text: "Suffix".to_s, count: 2
    assert_select "tr>td", text: "Salutation".to_s, count: 2
    assert_select "tr>td", text: "Client".to_s, count: 2
    assert_select "tr>td", text: "Email".to_s, count: 2
    assert_select "tr>td", text: "Profession".to_s, count: 2
    assert_select "tr>td", text: "Communication List".to_s, count: 2
  end
end
