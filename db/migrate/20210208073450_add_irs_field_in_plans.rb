class AddIrsFieldInPlans < ActiveRecord::Migration[6.0]
  def change
    add_column :plans, :irs_plan_number, :integer
    add_column :plans, :software_plan_id, :integer
    add_column :plans, :trust_id, :integer
    add_column :plans, :investment_provider, :string
    add_column :plans, :plan_status, :string
  end
end
