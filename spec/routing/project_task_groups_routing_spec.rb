require "rails_helper"

RSpec.describe ProjectTaskGroupsController, type: :routing do
  describe "routing" do
    it "routes to #index" do
      expect(get: "/project_task_groups").to route_to("project_task_groups#index")
    end

    it "routes to #new" do
      expect(get: "/project_task_groups/new").to route_to("project_task_groups#new")
    end

    it "routes to #show" do
      expect(get: "/project_task_groups/1").to route_to("project_task_groups#show", id: "1")
    end

    it "routes to #edit" do
      expect(get: "/project_task_groups/1/edit").to route_to("project_task_groups#edit", id: "1")
    end


    it "routes to #create" do
      expect(post: "/project_task_groups").to route_to("project_task_groups#create")
    end

    it "routes to #update via PUT" do
      expect(put: "/project_task_groups/1").to route_to("project_task_groups#update", id: "1")
    end

    it "routes to #update via PATCH" do
      expect(patch: "/project_task_groups/1").to route_to("project_task_groups#update", id: "1")
    end

    it "routes to #destroy" do
      expect(delete: "/project_task_groups/1").to route_to("project_task_groups#destroy", id: "1")
    end
  end
end
