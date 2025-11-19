SELECT * FROM {{ ref('silver_postcodes') }}
WHERE doterm IS NULL AND PostCode IS NOT NULL AND Latitude IS NOT NULL AND Longitude IS NOT NULL