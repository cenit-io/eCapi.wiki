# Cancel the order in the remote integration
data = {
  ordersn: order.number,
  cancel_reason: 'OUT_OF_STOCK',
  item_id: order.line_items[0].id.to_i,
  variation_id: order.line_items[0].variation_id.to_i
}

response = webhook.submit!(body: data.to_json)
response = JSON.parse(response, symbolize_names: true)

Cenit.fail(response[:error]) if response[:error]