FactoryBot.define do
  factory :project_task_group do
    ProjectTemplate { nil }
    name { "MyString" }
  end
end
