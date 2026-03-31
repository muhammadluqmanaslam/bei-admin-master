require "rails_helper"

RSpec.describe MasterProjectsController, type: :routing do
  describe "routing" do
    it "routes to #index" do
      expect(get: "/master_projects").to route_to("master_projects#index")
    end

    it "routes to #new" do
      expect(get: "/master_projects/new").to route_to("master_projects#new")
    end

    it "routes to #show" do
      expect(get: "/master_projects/1").to route_to("master_projects#show", id: "1")
    end

    it "routes to #edit" do
      expect(get: "/master_projects/1/edit").to route_to("master_projects#edit", id: "1")
    end


    it "routes to #create" do
      expect(post: "/master_projects").to route_to("master_projects#create")
    end

    it "routes to #update via PUT" do
      expect(put: "/master_projects/1").to route_to("master_projects#update", id: "1")
    end

    it "routes to #update via PATCH" do
      expect(patch: "/master_projects/1").to route_to("master_projects#update", id: "1")
    end

    it "routes to #destroy" do
      expect(delete: "/master_projects/1").to route_to("master_projects#destroy", id: "1")
    end
  end
end
