class Plan < ApplicationRecord
  validates :legal_plan_name, :plan_type, :effective_date_of_service, :plan_end, :admin_type, presence: true
  belongs_to :client
  has_many :projects, dependent: :destroy
  belongs_to :sub_category, foreign_key: :plan_type, primary_key: :id, class_name: 'SubCategory', optional: true
  acts_as_paranoid
  validate :valid_date_range_required
  validates_length_of :irs_plan_number, :trust_id, :software_plan_id,:maximum => 9
  has_paper_trail

  def valid_date_range_required
    if (effective_date_of_service && plan_end) && (effective_date_of_service > plan_end)
      errors.add(:plan_end, 'must be greater than Effective Date Of Service')
    end
  end

  ransacker :plan_end do
    Arel.sql("to_char(\"#{table_name}\".\"plan_end\", 'MM/DD/YY')")
  end

  ransacker :effective_date_of_service do
    Arel.sql("to_char(\"#{table_name}\".\"effective_date_of_service\", 'MM/DD/YY')")
  end

  ransacker :irs_plan_number do
    Arel.sql("to_char(\"#{table_name}\".\"irs_plan_number\", '999999999')")
  end

  ransacker :software_plan_id do
    Arel.sql("to_char(\"#{table_name}\".\"software_plan_id\", '999999999')")
  end

  ransacker :trust_id do
    Arel.sql("to_char(\"#{table_name}\".\"trust_id\", '999999999')")
  end

end
