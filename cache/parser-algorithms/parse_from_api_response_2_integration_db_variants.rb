source[:variants].map do |variant|
  {
    remote_variant_id: variant[:id],
    sku: variant[:sku],
    data: variant.dup
  }
end