{% macro get_vendor_names(vendor_id_column) %}

{% set vendor_names = {
      1: 'Creative Mobile Technologies, LLC',
      2: 'VeriFone Inc.',
      4:  'Unknown Vendor'
} %}

case {{ vendor_id_column }}
    {% for vendor_id, vendor_name in vendor_names.items() %}
    when {{ vendor_id }} then '{{ vendor_name }}'
    {% endfor %}
end
{% endmacro %}