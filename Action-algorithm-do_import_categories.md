### Action algorithm do_import_categories

Allows submitting a request to the remote integration platform to get and import the product categories.
    
### Definition:
```YAML
    namespace: "Ov2Anyone"
    name: "do_import_categories"
    parameters:
      - name: "integration_id"
        required: true
        
      - name: "task"
        required: true
        
```

#### Example:
```RUBY
ns_omna = Cenit.namespace(:OMNAv2)
ns_channel = Cenit.namespace(:Ov2Shopee)

integration = ns_omna.algorithm(:do_require_integration).run([integration_id])
auth = integration.authorization
conn = ns_omna.algorithm(:do_require_connection).run([integration.channel])
current_time = DateTime.try(:now)

# Get categories from the remote integration
categories = begin
  webhook = ns_channel.webhook(:get_categories)

  data = {}
  response = webhook.with(conn).and(auth).submit!(body: data.to_json)
  response = JSON.parse(response, symbolize_names: true)

  Cenit.fail(response[:msg] || response[:error]) if response[:error]

  response[:categories]
end

ns_omna.algorithm(:parse_from_api_response_2_integration_db_records).run([categories, integration, :Category, task])
ns_omna.algorithm(:do_delete_non_updated_records).run([integration.channel, :Category, current_time, task])

integration.last_import_categories_date = current_time.iso8601
integration.save

nil
```

### See also:
* [Action algorithms](Action-algorithms)