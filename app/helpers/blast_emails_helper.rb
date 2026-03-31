module BlastEmailsHelper
  def find_blast_email_category(subcategory_id)
    begin
      @blast_email_categories.detect{|category|category.id == subcategory_id.to_i}&.name if subcategory_id.present?
    rescue
    end
  end

  def find_mailing_type(subcategory_id)
    begin
      @mailing_types.detect{|category|category.id == subcategory_id.to_i}&.name if subcategory_id.present?
    rescue
    end
  end
end