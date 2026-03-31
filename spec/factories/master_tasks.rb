FactoryBot.define do
  factory :master_task do
    master_task_group { nil }
    task_name { "MyString" }
  end
end
