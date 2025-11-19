{% macro  bronze_select(source_name, table_name) %}
  SELECT *,
  cast('{{ run_started_at }}' AS date) AS bronze_ingestion_date
  FROM {{source(source_name,table_name)}}
{% endmacro %}