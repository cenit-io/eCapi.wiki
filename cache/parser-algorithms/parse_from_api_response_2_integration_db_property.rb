{
  property_id: source[:attribute_id],
  name: source[:attribute_name],
  label: source[:attribute_name],
  input_type: source[:input_type].underscore.to_sym,
  required: source[:is_mandatory],
  options: source[:options],
  source: 'product'
}