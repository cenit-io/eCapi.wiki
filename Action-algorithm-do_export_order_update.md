### Action algorithm do_export_order_update

TODO: Description...
    
### Definition:
```YAML
    namespace: Ov2Anyone
    name: do_export_order_update
    parameters:
      - name: data
        required: true
        
      - name: target_integration
        required: true
        
      - name: webhook
        required: true
        
      - name: order_exported
        required: true
        
      - name: task
        required: true
        
```

#### Example:
```RUBY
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
```

### See also:
* [Action algorithms](Action-algorithms)