class BulkCreationMailer < ApplicationMailer
  default from: 'mohammad.haris@devbox.co'

  def successful_creation(count, not_plan_ids, user_mail)
    @count = count
    @not_plan_ids = not_plan_ids
    mail(to: user_mail, subject: 'Project Bulk Creation')
  end

  def clients_email(client_mail, project_name)
    @project_name = project_name
    mail(to: 'email.from.devbox@gmail.com', subject: 'Project Bulk Creation')
  end

  def bulk_mail(client_mail, subject, message, project_name)
    @message = message
    @project_name = project_name
    mail(to: 'email.from.devbox@gmail.com', subject: subject)
  end

end
