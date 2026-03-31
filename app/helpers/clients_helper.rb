module ClientsHelper

  def find_status(subcategory_id)
    begin
      @statuses.detect{|status| status.id == subcategory_id.to_i}&.name if subcategory_id.present?
    rescue
    end
  end

  def find_category(subcategory_id)
    begin
      @categories.detect{|category| category.id == subcategory_id.to_i}&.name if subcategory_id.present?
    rescue
    end
  end

  def find_address(id)
    address = Address.find(id)
    address_array = Array.new
    address_array = address_array.append(address&.address1)
    address_array = address_array.append(address&.address2)
    address_array = address_array.append(address&.city)
    address_array = address_array.append(address&.state)
    address_array = address_array.append(address&.zip)
    address_array.reject{|c| c.empty?}
    address_str=address_array.reject{|c| c.empty?}.join(',')
  end

end
