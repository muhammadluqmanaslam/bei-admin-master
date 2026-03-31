require "rails_helper"

RSpec.describe BeiEmployeesController, type: :routing do
  describe "routing" do
    it "routes to #index" do
      expect(get: "/bei_employees").to route_to("bei_employees#index")
    end

    it "routes to #new" do
      expect(get: "/bei_employees/new").to route_to("bei_employees#new")
    end

    it "routes to #show" do
      expect(get: "/bei_employees/1").to route_to("bei_employees#show", id: "1")
    end

    it "routes to #edit" do
      expect(get: "/bei_employees/1/edit").to route_to("bei_employees#edit", id: "1")
    end


    it "routes to #create" do
      expect(post: "/bei_employees").to route_to("bei_employees#create")
    end

    it "routes to #update via PUT" do
      expect(put: "/bei_employees/1").to route_to("bei_employees#update", id: "1")
    end

    it "routes to #update via PATCH" do
      expect(patch: "/bei_employees/1").to route_to("bei_employees#update", id: "1")
    end

    it "routes to #destroy" do
      expect(delete: "/bei_employees/1").to route_to("bei_employees#destroy", id: "1")
    end
  end
end
