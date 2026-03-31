class BlastEmailsController < InheritedResources::Base

  before_action :blast_emails_load_resource, only: %i[show edit new index]

  def blast_emails_load_resource
    @mailing_types = SubCategory.mailing_types&.sort_by(&:name)
    @from_types = SubCategory.from_types&.sort_by(&:created_at)
    @assigned_to = SubCategory.assigned_to&.sort_by(&:name)
    @blast_email_categories = SubCategory.blast_email_categories&.sort_by(&:name)
  end

  def index
    @blast_emails = BlastEmail.paginate(page: params[:page]).order('created_at DESC')
  end

  def create
    @blast_email = BlastEmail.new(blast_email_params)
    @blast_email.created_by = current_user.id
    if @blast_email.save
      redirect_to blast_emails_path
    else
      blast_emails_load_resource
      render :new
    end
  end

  def update
    @blast_email = BlastEmail.find(params[:id])
    @blast_email.updated_by = current_user.id
    if @blast_email.update_attributes(blast_email_params)
      redirect_to blast_emails_path
    else
      blast_emails_load_resource
      render :edit
    end
  end
  private

  def blast_email_params
    params.require(:blast_email).permit(:name, :description, :use_html, :mailing_type, :from_type, :include_all_plan_ccs, :send_to_cc_option, :blast_email_category, :active)
  end
end
