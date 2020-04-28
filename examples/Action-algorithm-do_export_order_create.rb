# Put order to the remote integration
order = begin
  body = error = nil

  webhook.submit!(body: data.to_json) do |response|
    if response.code !~ /^2\d\d$/
      error = "[#{response.code}] - #{response.body}"
    else
      body = JSON.parse(response.body, symbolize_names: true)
    end
  end

  Cenit.fail(error) unless error.nil?

  body
end

# Returns data to create order exported record.
{ exported_id: "#{order[:orderId]}|#{order[:orderKey]}", exported_number: order[:orderNumber] }