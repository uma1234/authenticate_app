class WelcomeEmailJob < ApplicationJob
  queue_as :default

  def perform(*args)
    # Do something later
     user = User.find(user_id)
    UserMailer.welcome_email(user).deliver_now
  end
end
