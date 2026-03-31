FactoryBot.define do
  factory :employee_message do
    employee_message { "MyString" }
    ref_obj { "MyString" }
    ref_id { 1 }
    message { "MyString" }
    modified_by { "MyString" }
    receiver { "MyString" }
  end
end
