require 'rails_helper'

RSpec.describe "clients/edit", type: :view do
  before(:each) do
    @client = assign(:client, Client.create!(
      client_name: "MyString",
      website_url: "MyString",
      client_id: "MyString",
      status: "MyString",
      category: "MyString",
      search_text: "MyString"
    ))
  end

  it "renders the edit client form" do
    render

    assert_select "form[action=?][method=?]", client_path(@client), "post" do

      assert_select "input[name=?]", "client[client_name]"

      assert_select "input[name=?]", "client[website_url]"

      assert_select "input[name=?]", "client[client_id]"

      assert_select "input[name=?]", "client[status]"

      assert_select "input[name=?]", "client[category]"

      assert_select "input[name=?]", "client[search_text]"
    end
  end
end
