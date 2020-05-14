limit = 1000
offset = task.state[:offset] ||= 0

# Get brands from the remote integration
brands = begin
  tps = { 'limit' => limit, 'offset' => offset }

  response = webhook.submit!(template_parameters: tps)
  response = JSON.parse(response, symbolize_names: true)

  Cenit.fail(response[:message]) if response[:code].to_i != 0

  response[:data]
end

if (items.count == limit)
  task.state[:offset] += limit
  task.state[:import_next_block] = true
end

brands