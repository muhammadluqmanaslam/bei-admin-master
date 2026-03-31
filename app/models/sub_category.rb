class SubCategory < ApplicationRecord
  validates :name, presence: true
  belongs_to :category
  scope :active_sub_categories, -> {where(active: true).order('created_at DESC')}

  enum category_type: {
    ct: 'Confirmation Types',
    at: 'Admin type',
    pt: 'Plan type',
    st: 'Status',
    cg: 'Category',
    prt: 'Project Type',
    mt: 'Mailing type',
    ft: 'From type',
    ast: 'Assigned To',
    bec: 'Blast Email Category',
    tc: 'Time Code',
    wt: 'Workqueue',
    str: 'Security role',
    cp: 'Contact-Prefix',
    cs: 'Contact-Suffix',
    pr: 'Profession',
    ps: 'Plan Status'
  }

  def self.plan_status
    plan_statuses = Category.find_by(category_type: category_types[:ps])
    return unless plan_statuses

    plan_statuses.sub_categories&.active_sub_categories
  end

  def self.professions
    professions = Category.find_by(category_type: category_types[:pr])
    return unless professions

    professions.sub_categories&.active_sub_categories
  end

  def self.contact_prefixes
    contact_prefixes = Category.find_by(category_type: category_types[:cp])
    return unless contact_prefixes

    contact_prefixes.sub_categories&.active_sub_categories
  end

  def self.contact_suffixes
    contact_suffixes = Category.find_by(category_type: category_types[:cs])
    return unless contact_suffixes

    contact_suffixes.sub_categories&.active_sub_categories
  end

  def self.security_roles
    security_roles = Category.find_by(category_type: category_types[:str])
    return unless security_roles

    security_roles.sub_categories&.active_sub_categories
  end

  def self.confirmation_types
    confirmation_types = Category.find_by(category_type: category_types[:ct])
    return unless confirmation_types

    confirmation_types.sub_categories&.active_sub_categories
  end

  def self.admin_types
    admin_types = Category.find_by(category_type: category_types[:at])
    return unless admin_types

    admin_types.sub_categories.active_sub_categories
  end

  def self.plan_types
    plan_types = Category.find_by(category_type: category_types[:pt])
    return unless plan_types

    plan_types.sub_categories.active_sub_categories
  end

  def self.statuses
    statuses = Category.find_by(category_type: category_types[:st])
    return unless statuses

    statuses.sub_categories.active_sub_categories
  end

  def self.categories
    categories = Category.find_by(category_type: category_types[:cg])
    return unless categories

    categories.sub_categories.active_sub_categories
  end

  def self.project_types
    project_types = Category.find_by(category_type: category_types[:prt])
    return unless project_types

    project_types.sub_categories.active_sub_categories
  end

  def self.mailing_types
    mailing_types = Category.find_by(category_type: category_types[:mt])
    return unless mailing_types

    mailing_types.sub_categories.active_sub_categories
  end

  def self.from_types
    from_types = Category.find_by(category_type: category_types[:ft])
    return unless from_types

    from_types.sub_categories.active_sub_categories
  end

  def self.assigned_to
    assigned_to = Category.find_by(category_type: category_types[:ast])
    return unless assigned_to

    assigned_to.sub_categories.active_sub_categories
  end

  def self.blast_email_categories
    blast_email_categories = Category.find_by(category_type: category_types[:bec])
    return unless blast_email_categories

    blast_email_categories.sub_categories.active_sub_categories
  end

  def self.time_codes
    time_codes = Category.find_by(category_type: category_types[:tc])
    return unless time_codes

    time_codes.sub_categories.active_sub_categories
  end

  def self.workqueues
    workqueues = Category.find_by(category_type: category_types[:wt])
    return unless workqueues

    workqueues.sub_categories.active_sub_categories
  end
end
