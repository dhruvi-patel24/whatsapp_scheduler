# app/services/whatsapp_sender.rb
require 'twilio-ruby'

class WhatsappSender
  def self.send_message(client)
    account_sid = ENV['TWILIO_ACCOUNT_SID']
    auth_token  = ENV['TWILIO_AUTH_TOKEN']

    @client = Twilio::REST::Client.new(account_sid, auth_token)

    message = @client.messages.create(
      from: 'whatsapp:+14155238886',
      to: 'whatsapp:+917043347835',
      body: "Hey, #{client.name}! You call has been scheduled today(#{Date.today})"
    )
  end
end
