{% macro grant_select(role='governance_admin') %}
  {% if execute %}
    grant usage on schema {{ this.schema }} to {{ role }};
    grant select on table {{ this }} to {{ role }};
  {% endif %}
{% endmacro %}
