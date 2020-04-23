### Action algorithm do_after_authorize

Allows validate the authorization and start some processes after successful authorization.
    
### Definition:
```YAML
    namespace: "Ov2Anyone"
    name: "do_after_authorize"
    parameters:
      - name: "integration_id"
        required: true
        
      - name: "task"
        required: true
        
```

#### Example:
```RUBY
ns_omna = Cenit.namespace(:OMNAv2)

do_notify = ns_omna.algorithm(:do_notify)
do_asynchronous_task = ns_omna.algorithm(:do_asynchronous_task)
do_require_integration = ns_omna.algorithm(:do_require_integration)
do_require_algorithm = ns_omna.algorithm(:do_require_algorithm)
do_require_webhook = ns_omna.algorithm(:do_require_webhook)

integration = do_require_integration.run([integration_id])

# Validate authorization
begin
  integration_country = integration.channel.gsub(/^Ov2Shopee/, '')

  webhook = do_require_webhook.run([integration, :get_integration_metadata])
  response = webhook.submit!(body: '{}')
  response = JSON.parse(response, symbolize_names: true)

  if integration_country != 'SB' && response[:country] != integration_country
    integration.authorization.cancel!
    Cenit.fail("Invalid store country, #{integration_country} expected and #{response[:country]} received.")
  end
end

join_group = "AFTER-AUTHORIZE-#{integration.id}"

do_notify.run(["Add task to import logistics from #{integration.name}@#{integration.channel} integration.", :info, task])
action = do_require_algorithm.run([integration, :do_import_logistics])
message = {
  description: "Importing logistics from #{integration_id} integration",
  join_group: join_group,
  input: [integration_id]
}
do_asynchronous_task.run([action, message, join_group])

do_notify.run(["Add task to import categories from #{integration_id} integration.", :info, task])
action = do_require_algorithm.run([integration, :do_import_categories])
message = {
  description: "Importing product categories from #{integration_id} integration.",
  join_group: join_group,
  input: [integration_id]
}
do_asynchronous_task.run([action, message, join_group])
```

### See also:
* [Action algorithms](Action-algorithms)