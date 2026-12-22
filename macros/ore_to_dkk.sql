{% macro ore_to_dkk(column_name, scale=2) %}
    round({{ column_name }} / 100, {{ scale }})
{% endmacro %}