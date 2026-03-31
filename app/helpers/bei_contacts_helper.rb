module BeiContactsHelper

  def find_client(client_id)
    begin
      @clients.detect{|client| client.id == client_id.to_i}.name
    rescue
    end
  end

  def find_profession(subcategory_id)
    begin
      @professions.detect{|profession| profession.id == subcategory_id.to_i}.name
    rescue
    end
  end

  def find_prefix(subcategory_id)
    begin
      @contact_prefixes.detect{|prefix| prefix.id == subcategory_id.to_i}&.name
    rescue
    end
  end

  def find_suffix(subcategory_id)
    begin
      @contact_suffixes.detect{|suffix| suffix.id==subcategory_id.to_i}&.name
    rescue
    end
  end

  def data_show
    if action_name == "new" || action_name == "create"
      return "Create Contact"
    else
      return "Update Contact"
    end
  end

end
