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
ns_shopee = Cenit.namespace(:Ov2Shopee)
ns_omna = Cenit.namespace(:OMNAv2)

do_notify = ns_omna.algorithm(:do_notify)
do_asynchronous_task = ns_omna.algorithm(:do_asynchronous_task)
integration = ns_omna.algorithm(:do_require_integration).run([integration_id])

# Validate authorization
begin
  conn = ns_omna.algorithm(:do_require_connection).run([integration.channel])

  auth = integration.authorization
  integration_country = integration.channel.gsub(/^Ov2Shopee/, '')

  webhook = ns_shopee.webhook(:get_integration_metadata)
  response = webhook.with(conn).and(auth).submit!(body: '{}')
  response = JSON.parse(response, symbolize_names: true)

  if integration_country != 'SB' && response[:country] != integration_country
    integration.authorization.cancel!
    Cenit.fail("Invalid store country, #{integration_country} expected and #{response[:country]} received.")
  end
end

join_group = "AFTER-AUTHORIZE-#{integration_id}"

do_notify.run(["Add task to import logistics from #{integration.name}@#{integration.channel} integration.", :info, task])
action = ns_shopee.algorithm(:do_import_logistics)
message = {
  description: "Importing logistics from #{integration_id} integration",
  join_group: join_group,
  input: [integration_id]
}
do_asynchronous_task.run([action, message, join_group])

do_notify.run(["Add task to import categories from #{integration_id} integration.", :info, task])
action = ns_shopee.algorithm(:do_import_categories)
message = {
  description: "Importing product categories from #{integration_id} integration.",
  join_group: join_group,
  input: [integration_id]
}
do_asynchronous_task.run([action, message, join_group])
```

### See also:
* [Action algorithms](Action-algorithms)