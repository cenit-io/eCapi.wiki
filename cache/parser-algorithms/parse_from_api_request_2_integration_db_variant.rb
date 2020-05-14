# Set the value of each property in the data structure of the variant record corresponding to the integration.
new_data[:properties].each do |property|
  option = variant.product.data[:options].detect { |o| o[:id] == property[:id] }
  variant_record.data["option#{option[:position]}"] = property[:value]
end