SELECT AVG(HousePrice) AS AvgHousePrice,
       REPLACE(TRIM(PostCode),' ','') AS PostCode,
         PropertyType
FROM {{ ref('silver_houseprices') }}
WHERE PostCode IS NOT NULL
GROUP BY REPLACE(TRIM(PostCode),' ','') , PropertyType
ORDER BY PostCode