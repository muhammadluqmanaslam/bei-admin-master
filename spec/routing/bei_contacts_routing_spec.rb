require "rails_helper"

RSpec.describe BeiContactsController, type: :routing do
  describe "routing" do
    it "routes to #index" do
      expect(get: "/bei_contacts").to route_to("bei_contacts#index")
    end

    it "routes to #new" do
      expect(get: "/bei_contacts/new").to route_to("bei_contacts#new")
    end

    it "routes to #show" do
      expect(get: "/bei_contacts/1").to route_to("bei_contacts#show", id: "1")
    end

    it "routes to #edit" do
      expect(get: "/bei_contacts/1/edit").to route_to("bei_contacts#edit", id: "1")
    end


    it "routes to #create" do
      expect(post: "/bei_contacts").to route_to("bei_contacts#create")
    end

    it "routes to #update via PUT" do
      expect(put: "/bei_contacts/1").to route_to("bei_contacts#update", id: "1")
    end

    it "routes to #update via PATCH" do
      expect(patch: "/bei_contacts/1").to route_to("bei_contacts#update", id: "1")
    end

    it "routes to #destroy" do
      expect(delete: "/bei_contacts/1").to route_to("bei_contacts#destroy", id: "1")
    end
  end
end
