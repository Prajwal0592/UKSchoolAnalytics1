{% macro silver_select_cte(cte_name)%}
    SELECT *,
    cast('{{ run_started_at }}' AS date) AS silver_ingestion_date
    FROM {{ cte_name }}
    {% endmacro %}