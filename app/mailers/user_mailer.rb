class UserMailer < ApplicationMailer
 default from: 'mohammad.haris@devbox.co'

  def task_email(email, task)
    @task = task
    mail(to: email, subject: 'Welcome to Benefit Equity')
  end

end
