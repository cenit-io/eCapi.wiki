properties = []

# Set category property
properties << {
  id: 'category_id',
  label: 'Category (Product type)',
  required: true,
  read_only: false,
  input_type: 'text',
  options: [],
  value: product.category_id
}

properties << {
  id: 'tags',
  label: 'Tags',
  required: false,
  read_only: false,
  input_type: 'text',
  options: [],
  value: product.data[:tags]
}

%w(1st 2nd 3rd).each_with_index do |name, idx|
  option = product.data[:options].detect { |o| o[:position] == idx + 1 }
  properties << {
    id: "option_#{idx + 1}_name",
    label: "#{name} Option Name",
    start_section: "#{name} Option",
    required: false,
    read_only: false,
    input_type: 'text',
    options: [],
    value: option.try { |o| o[:name] }
  }
  properties << {
    id: "option_#{idx + 1}_values",
    label: "#{name} Option Values",
    required: false,
    read_only: false,
    input_type: 'tags',
    options: [],
    value: option.try { |o| o[:values] } || []
  }
end

properties