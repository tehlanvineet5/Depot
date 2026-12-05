namespace :orders do
  desc "Send order summary emails to all users"

  task send_summary: :environment do
    User.find_each do |user|
      next if user.orders.empty?
      puts "#{user.email_address}"
      OrderMailer.orders_summary(user).deliver_later
    end
    puts "All summary emails have been queued!"
  end
end
