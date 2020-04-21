### Action algorithms do_authorization_callback:

Allow set the template parameters of the authorization from the callback params in a callback authorization.
    
### Definition:
```YAML
    namespace: "Ov2Anyone"
    name: "do_authorization_callback"
    parameters:
      - name: "callback_params"
        type: "hash"
        required: true
        
      - name: "template_parameters"
        type: "hash"
        required: true
```

#### Example:
```RUBY
  template_parameters['api_key'] = callback_params[:api_key]
  template_parameters['key'] = callback_params[:key]
  template_parameters['user_id'] = callback_params[:user_id]
  template_parameters['pwd'] = callback_params[:pwd]
```

### See also:
* [Authorization](Authorization)
* [Action algorithms](Action-algorithms)