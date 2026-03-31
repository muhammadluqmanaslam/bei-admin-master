FactoryBot.define do
  factory :plan do
    client_name { "MyString" }
    legal_plan_name { "MyString" }
    plan_type { "MyString" }
    effective_date_of_service { "2020-11-26" }
    plan_end { "2020-11-26" }
    admin_type { "MyString" }
  end
end
