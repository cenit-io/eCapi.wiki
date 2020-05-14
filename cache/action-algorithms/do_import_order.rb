# Get order from integration
order = begin
  data = { ordersn_list: [number] }
  response = webhook.with(conn).and(auth).submit!(body: data.to_json)
  response = JSON.parse(response, symbolize_names: true)

  Cenit.fail(response[:msg] || response[:error]) if response[:error]

  response[:orders].first
end

order