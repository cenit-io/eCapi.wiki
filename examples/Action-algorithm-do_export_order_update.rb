# Update order in the remote integration
order = begin
  body = error = nil

  data[:orderKey] ||= order_exported.exported_id.split(/\|/).last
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

nil