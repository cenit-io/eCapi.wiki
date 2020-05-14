# Get document from the remote integration

data = { ordersn_list: [order.number], is_batch: false }
response = webhook.submit!(body: data.to_json)
response = JSON.parse(response, symbolize_names: true)

Cenit.fail(response[:msg] || response[:error]) if response[:error]
Cenit.fail(response[:result][:errors][0][:error_description]) if response[:result][:errors].any?

{
  file: Base64.strict_encode64(URI.parse(response[:result][:airway_bills][0][:airway_bill]).read),
  mime_type: 'application/pdf',
  document_type: doc_type
}
