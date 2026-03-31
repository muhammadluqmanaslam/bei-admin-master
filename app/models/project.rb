class Project < ApplicationRecord
  validates :project_type,presence: true
  belongs_to :project_template
  belongs_to :plan
  acts_as_paranoid
  validate :valid_date_range_required
  has_paper_trail

  def valid_date_range_required
    if (start_date && end_date) && (start_date > end_date)
      errors.add(:end_date, 'must be greater than start date')
    end
  end

  def self.open_spreadsheet(file)
    case File.extname(file.original_filename)
    when '.csv' then  Roo::CSV.new(file.path, packed: nil, file_warning: :ignore, csv_options: { encoding: Encoding::SJIS })
    when '.xls' then  Roo::Excel.new(file.path, packed: nil, file_warning: :ignore)
    when '.xlsx' then Roo::Excelx.new(file.path, packed: nil, file_warning: :ignore)
    else raise "Unknown file type: #{file.original_filename}"
    end
  end

  ransacker :start_date do
    Arel.sql("to_char(\"#{table_name}\".\"start_date\", 'MM/DD/YY')")
  end

  ransacker :end_date do
    Arel.sql("to_char(\"#{table_name}\".\"end_date\", 'MM/DD/YY')")
  end

end
