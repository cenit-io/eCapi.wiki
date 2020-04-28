### Action algorithm do_export_orders

TODO: Description...
    
### Definition:
```YAML
    namespace: Ov2Anyone
    name: do_export_orders
    parameters:
      - name: source_integration_id
        required: true
        
      - name: target_integration_id
        required: false
        
      - name: task
        required: false
        
```

#### Example:
```RUBY
Cenit.namespace(:OMNAv2).algorithm(:do_export_orders).run([source_integration_id, target_integration_id, task])
```

### See also:
* [Action algorithms](Action-algorithms)