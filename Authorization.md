An authorization named "base" must be created. This can be generic and defined in the main namespace (**`Ov2Anyone`**) or custom 
defined in the namespaces of each channel (**`Ov2AnyoneID, Ov2AnyoneMY, ...`**). In either case, you can use **`template_parameters`** 
and the algorithms **`do_authorization_callback`** and **`do_after_authorize`** to set the values ​​of the **`template_parameters`** and validate 
the authorization process.

### Algorithm do_authorization_callback:

### Definition:
```YAML
    namespace: "Ov2Anyone"
    name: "do_authorization_callback"
    description: "Allow set the template parameters of the authorization from the callback params in a callback authorization."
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
* [Connection](Connection)