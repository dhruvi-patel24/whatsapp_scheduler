# lib/tasks/send_messages.rake
namespace :messages do
  desc "Send scheduled WhatsApp messages"
  task send: :environment do
    clients = Client.where(scheduled_date: Date.today)

    clients.find_each do |client|
      WhatsappSender.send_message(client)
      client.update(sent: true)
    end
  end
end
