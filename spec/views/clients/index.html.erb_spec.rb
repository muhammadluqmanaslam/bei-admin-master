require 'rails_helper'

RSpec.describe "clients/index", type: :view do
  before(:each) do
    assign(:clients, [
      Client.create!(
        client_name: "Client Name",
        website_url: "Website Url",
        client_id: "Client",
        status: "Status",
        category: "Category",
        search_text: "Search Text"
      ),
      Client.create!(
        client_name: "Client Name",
        website_url: "Website Url",
        client_id: "Client",
        status: "Status",
        category: "Category",
        search_text: "Search Text"
      )
    ])
  end

  it "renders a list of clients" do
    render
    assert_select "tr>td", text: "Client Name".to_s, count: 2
    assert_select "tr>td", text: "Website Url".to_s, count: 2
    assert_select "tr>td", text: "Client".to_s, count: 2
    assert_select "tr>td", text: "Status".to_s, count: 2
    assert_select "tr>td", text: "Category".to_s, count: 2
    assert_select "tr>td", text: "Search Text".to_s, count: 2
  end
end
