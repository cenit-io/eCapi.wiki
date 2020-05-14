source[:line_items].try(:map) do |item|
  {
    id: item[:id],
    name: item[:name],
    quantity: item[:quantity],
    price: item[:price],
    currency: source[:currency],
    sku: item[:sku],
    variation_id: item[:variant_id]
  }
end