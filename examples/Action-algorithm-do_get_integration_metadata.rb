# Get metadata from the remote integration
metadata = begin
  response = webhook.submit!(body: '{}')
  response = JSON.parse(response, symbolize_names: true)

  Cenit.fail(response[:msg] || response[:error]) if response[:error]

  response
end

metadata