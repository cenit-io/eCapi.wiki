### Action algorithm do_get_settings

Returns the available integration settings with its available channels.
    
### Definition:
```YAML
    namespace: "Ov2Anyone"
    name: "do_get_settings"
    parameters:
```

#### Example:
```RUBY
{
  available_channels: [
    { name: 'Ov2ShopeeID', title: 'Shopee [ID]' },
    { name: 'Ov2ShopeeMY', title: 'Shopee [MY]' },
    { name: 'Ov2ShopeePH', title: 'Shopee [PH]' },
    { name: 'Ov2ShopeeSG', title: 'Shopee [SG]' },
    { name: 'Ov2ShopeeTH', title: 'Shopee [TH]' },
    { name: 'Ov2ShopeeVN', title: 'Shopee [VN]' },
    { name: 'Ov2ShopeeSB', title: 'Shopee [Sandbox]' }
  ]
}
```

### See also:
* [Action algorithms](Action-algorithms)