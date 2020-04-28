### Action algorithm do_export_order

TODO: Description...
    
### Definition:
```YAML
    namespace: Ov2Anyone
    name: do_export_order
    parameters:
      - name: source
        required: true
        
      - name: target_integration_id
        required: true
        
      - name: task
        required: true
        
```

#### Example:
```RUBY
Cenit.namespace(:OMNAv2).algorithm(:do_export_order).run([source, target_integration_id, task])
```

### See also:
* [Action algorithms](Action-algorithms)