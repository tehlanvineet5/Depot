namespace :users do
  desc "Promote an existing user to admin using email address"

  task :make_admin, [ :email ] => :environment do |_task, args|
    email = args[:email].to_s.strip.downcase

    if email.blank?
      abort "Please provide an email address."
    end

    user = User.find_by(email_address: email)

    unless user
      abort "No user found with email: #{email}"
    end

    unless user.update(role: "admin")
      abort "Could not promote user: #{user.errors.full_messages.join(', ')}"
    end

    puts "#{user.email_address} is now an admin."
  end
end
