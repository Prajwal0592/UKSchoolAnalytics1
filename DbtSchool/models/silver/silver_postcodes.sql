WITH Cleaned_Postcodes AS (
    SELECT
    cast(postcode AS STRING) AS PostCode,
    cast(easting AS FLOAT) AS Easting,
    cast(northing AS FLOAT) AS Northing,
    cast(latitude AS FLOAT) AS Latitude,
    cast(longitude AS FLOAT) AS Longitude,
    cast(rural_urban AS STRING) AS Rural_Urban,
    cast(average_income AS FLOAT) AS Average_Income,
    cast(country AS STRING) AS Country
    FROM {{ref('bronze_postcodes')}}
    WHERE postcode IS NOT NULL AND terminated IS NULL AND latitude IS NOT NULL AND longitude IS NOT NULL AND northing IS NOT NULL AND easting IS NOT NULL 

),
first_column AS(
    SELECT *,
    row_number() OVER (ORDER BY PostCode) AS RowNo
    FROM Cleaned_Postcodes
),
CleanedTable AS (SELECT
RowNo,
PostCode,
Easting,
Northing,
Latitude,
Longitude,
Rural_Urban,
Average_Income
from first_column)

{{ silver_select_cte('CleanedTable') }}