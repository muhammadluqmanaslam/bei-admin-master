class BlastEmails < ActiveRecord::Migration[6.0]
  def change
    create_table :blast_emails do |t|
      t.string :name
      t.string :description
      t.boolean :use_html
      t.string :mailing_type
      t.string :from_type
      t.string :option
      t.boolean :include_all_plan_ccs
      t.boolean :send_to_cc_option
      t.string :blast_email_category
      t.boolean :active

      t.timestamps
    end
  end
end
