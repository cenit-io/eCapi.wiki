### Action algorithm do_export_order_create

TODO: Description...
    
### Definition:
```YAML
    namespace: Ov2Anyone
    name: do_export_order_create
    parameters:
      - name: data
        required: true
        
      - name: target_integration
        required: true
        
      - name: webhook
        required: true
        
      - name: task
        required: true
        
```

#### Example:
```RUBY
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
```

### See also:
* [Action algorithms](Action-algorithms)