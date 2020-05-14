# Create an product in the remote integration
product = begin
            response = webhook.submit!(body: { 'product' => data }.to_json)
            response = JSON.parse(response, symbolize_names: true)

            Cenit.fail(response[:errors]) if response[:errors]

            response[:product]
          end

# Returns the remote_product_id.
product[:id]