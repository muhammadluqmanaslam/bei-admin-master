require 'rails_helper'

RSpec.describe "bei_contacts/show", type: :view do
  before(:each) do
    @bei_contact = assign(:bei_contact, BeiContact.create!(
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
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/Prefix/)
    expect(rendered).to match(/First Name/)
    expect(rendered).to match(/Middle Initial/)
    expect(rendered).to match(/Last Name/)
    expect(rendered).to match(/Suffix/)
    expect(rendered).to match(/Salutation/)
    expect(rendered).to match(/Client/)
    expect(rendered).to match(/Email/)
    expect(rendered).to match(/Profession/)
    expect(rendered).to match(/Communication List/)
  end
end
