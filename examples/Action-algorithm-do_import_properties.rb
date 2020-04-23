# Get categories attrs from the remote integration
properties = begin
  data = { 'category_id' => category.id }

  response = webhook.submit!(body: data.to_json)
  response = JSON.parse(response, symbolize_names: true)

  Cenit.fail(response[:msg] || response[:error]) if response[:error]

  response[:attributes]
end

properties