{#
  Airbyte already owns a physical schema literally named "bronze" (raw
  landing). To keep dbt's medallion layers unambiguous, custom schemas
  (staging/silver/gold/seeds/snapshots) are used as-is, without dbt's
  default "<target_schema>_<custom_schema>" prefixing.
#}
{% macro generate_schema_name(custom_schema_name, node) -%}
    {%- if custom_schema_name is none -%}
        {{ target.schema }}
    {%- else -%}
        {{ custom_schema_name | trim }}
    {%- endif -%}
{%- endmacro %}
