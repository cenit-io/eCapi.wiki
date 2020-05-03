source ||= {}

{
  first_name: source[:first_name],
  last_name: source[:last_name],
  country: source[:country],
  state: source[:province],
  city: source[:city],
  phone: [source[:phone], source[:phone]].compact.join(', '),
  zip_code: source[:zip],
  address: source[:address1]
}