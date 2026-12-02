{% macro flag_string_to_bool(store_and_fwd_flag) %}
{% set flags_dict = {
    'Y': true,
    'N': false
}%}

case {{ store_and_fwd_flag }}
    {% for flag, bool_value in flags_dict.items() %}
    when  '{{ flag }}' then {{ bool_value }} 
    {% endfor %} 
    
end
{% endmacro %}