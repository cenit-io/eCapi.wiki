# Mapping product from db record of OMNAv2.

product_in_omna = source
{
  title: product_in_omna[:name],
  body_html: product_in_omna[:description]
}