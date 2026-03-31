require "rails_helper"

RSpec.describe TemplateTasksController, type: :routing do
  describe "routing" do
    it "routes to #index" do
      expect(get: "/template_tasks").to route_to("template_tasks#index")
    end

    it "routes to #new" do
      expect(get: "/template_tasks/new").to route_to("template_tasks#new")
    end

    it "routes to #show" do
      expect(get: "/template_tasks/1").to route_to("template_tasks#show", id: "1")
    end

    it "routes to #edit" do
      expect(get: "/template_tasks/1/edit").to route_to("template_tasks#edit", id: "1")
    end


    it "routes to #create" do
      expect(post: "/template_tasks").to route_to("template_tasks#create")
    end

    it "routes to #update via PUT" do
      expect(put: "/template_tasks/1").to route_to("template_tasks#update", id: "1")
    end

    it "routes to #update via PATCH" do
      expect(patch: "/template_tasks/1").to route_to("template_tasks#update", id: "1")
    end

    it "routes to #destroy" do
      expect(delete: "/template_tasks/1").to route_to("template_tasks#destroy", id: "1")
    end
  end
end
