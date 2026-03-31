require 'rails_helper'

RSpec.describe "bei_contacts/new", type: :view do
  before(:each) do
    assign(:bei_contact, BeiContact.new(
      prefix: "MyString",
      first_name: "MyString",
      middle_initial: "MyString",
      last_name: "MyString",
      suffix: "MyString",
      salutation: "MyString",
      client: "MyString",
      email: "MyString",
      profession: "MyString",
      communication_list: "MyString"
    ))
  end

  it "renders new bei_contact form" do
    render

    assert_select "form[action=?][method=?]", bei_contacts_path, "post" do

      assert_select "input[name=?]", "bei_contact[prefix]"

      assert_select "input[name=?]", "bei_contact[first_name]"

      assert_select "input[name=?]", "bei_contact[middle_initial]"

      assert_select "input[name=?]", "bei_contact[last_name]"

      assert_select "input[name=?]", "bei_contact[suffix]"

      assert_select "input[name=?]", "bei_contact[salutation]"

      assert_select "input[name=?]", "bei_contact[client]"

      assert_select "input[name=?]", "bei_contact[email]"

      assert_select "input[name=?]", "bei_contact[profession]"

      assert_select "input[name=?]", "bei_contact[communication_list]"
    end
  end
end
