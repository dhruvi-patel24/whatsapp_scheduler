# app/services/whatsapp_sender.rb
require 'twilio-ruby'

class WhatsappSender
  def self.send_message(client)
    account_sid = 'ACefef8569080b7bac3a6902df6518d440'
    auth_token  = 'e4955ad2724606561dae16fb2c330844'

    @client = Twilio::REST::Client.new(account_sid, auth_token)

    message = @client.messages.create(
      from: 'whatsapp:+14155238886',
      content_sid: 'HXb5b62575e6e4ff6129ad7c8efe1f983e',
      content_variables: '{"1":"12/1","2":"3pm"}',
      to: 'whatsapp:+917043347835'
    )
  end
end
