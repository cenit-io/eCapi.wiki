source[:line_items].try(:map) do |item|
  {
    id: item[:id],
    name: item[:name],
    title: item[:name],
    quantity: item[:quantity],
    price: item[:price],
    currency: source[:currency],
    sku: item[:sku],
    variant_id: item[:variation_id]
  }
end