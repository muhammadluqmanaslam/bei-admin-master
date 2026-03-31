require 'rails_helper'

RSpec.describe "clients/show", type: :view do
  before(:each) do
    @client = assign(:client, Client.create!(
      client_name: "Client Name",
      website_url: "Website Url",
      client_id: "Client",
      status: "Status",
      category: "Category",
      search_text: "Search Text"
    ))
  end

  it "renders attributes in <p>" do
    render
    expect(rendered).to match(/Client Name/)
    expect(rendered).to match(/Website Url/)
    expect(rendered).to match(/Client/)
    expect(rendered).to match(/Status/)
    expect(rendered).to match(/Category/)
    expect(rendered).to match(/Search Text/)
  end
end
