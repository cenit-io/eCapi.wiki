### Action algorithm do_authorization_params_signer

Allows signing the parameters sent in the request for an authorization.
    
### Definition:
```YAML
    namespace: "Ov2Anyone"
    name: "do_authorization_params_signer"
    parameters:
      - name: "params"
        required: true
        
      - name: "template_params"
        required: true
        
```

#### Example:
```RUBY
secret = template_params['secret']
digest = OpenSSL::Digest.new_sign('sha256')

if params.delete(:authorization_request)
  params['token'] = digest.hexdigest(secret + template_params['redirect'])
else
  data = JSON.parse(template_params[:body])
  data.merge!(
    partner_id: template_params['identifier'].to_i,
    shopid: template_params['shop_id'].to_i,
    timestamp: Time.now.to_i
  )
  url = template_params[:url] + template_params[:path]
  msg = "#{url}|#{data.to_json}"

  template_params[:body].gsub!(/^.*$/, data.to_json)
  template_params['Authorization'] = OpenSSL::HMAC.hexdigest(digest, secret, msg)
end
```

### See also:
* [Action algorithms](Action-algorithms)