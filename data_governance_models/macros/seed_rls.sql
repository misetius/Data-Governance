{% macro apply_postgres_rls(role='governance_admin', policy_name=none) %}
  {% if execute %}
    {% set name = policy_name or (this.name ~ '_rls_policy') %}

  
    {% set sql_grant_schema %}
      grant usage on schema {{ this.schema }} to {{ role }};
    {% endset %}
    {% do run_query(sql_grant_schema) %}

    {% set sql_grant_table %}
      grant select on table {{ this }} to {{ role }};
    {% endset %}
    {% do run_query(sql_grant_table) %}

   
    {% set sql_enable %}
      alter table {{ this }} enable row level security;
    {% endset %}
    {% do run_query(sql_enable) %}

    {% set sql_force %}
      alter table {{ this }} force row level security;
    {% endset %}
    {% do run_query(sql_force) %}


    {% set sql_drop %}
      drop policy if exists {{ name }} on {{ this }};
    {% endset %}
    {% do run_query(sql_drop) %}

    {# 4. Luo uusi RLS-käytäntö #}
    {% set sql_create %}
      create policy {{ name }}
        on {{ this }}
        for all
        to {{ role }}
        using (true);
    {% endset %}
    {% do run_query(sql_create) %}

  {% endif %}
{% endmacro %}