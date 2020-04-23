# Get categories from the remote integration
categories = begin
  response = webhook.submit!
  response = JSON.parse(response, symbolize_names: true)

  Cenit.fail(response[:message]) if response[:code].to_i != 0

  response[:data]
end

categories