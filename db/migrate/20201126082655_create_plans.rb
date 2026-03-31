class CreatePlans < ActiveRecord::Migration[6.0]
  def change
    create_table :plans do |t|
      t.references :client
      t.string :legal_plan_name
      t.string :plan_type
      t.date :effective_date_of_service
      t.date :plan_end
      t.string :admin_type

      t.timestamps
    end
  end
end
