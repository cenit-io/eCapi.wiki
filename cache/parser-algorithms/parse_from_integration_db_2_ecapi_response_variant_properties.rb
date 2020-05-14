variant.product.data[:options].map do |option|
  {
    id: option[:id],
    label: option[:name],
    required: true,
    read_only: false,
    input_type: 'single_select',
    options: option[:values],
    value: variant.data["option#{option[:position]}"],
  }
end