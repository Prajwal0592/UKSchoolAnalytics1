WITH cleaned_houseprices AS (
    SELECT
    cast(Price AS FLOAT) AS HousePrice,
    try_to_date(TransactionDate, 'M/d/yyyy') AS TransactionDate,
    cast(Postcode AS STRING) AS PostCode,
    cast(Property_Type AS STRING) AS PropertyType,
    cast(`Old/New` AS STRING) AS NewBuild,
    cast(Duration AS STRING) AS FreeholdOrLeasehold,
    cast(FlatNo AS STRING) AS FlatNo,
    cast(HouseNo AS STRING) AS HouseNo,
    cast(Street AS STRING) AS Street,
    cast(Locality AS STRING) AS Locality,
    cast(City AS STRING) AS City,
    cast(District AS STRING) AS District
    FROM {{ref('bronze_houseprices')}}
    WHERE Price IS NOT NULL
),
first_column AS(
    SELECT *,
    row_number() OVER (ORDER BY TransactionDate DESC,HousePrice DESC) AS RowNo
    FROM cleaned_houseprices
),

CleanedTable AS (SELECT
RowNo,
HousePrice,
TransactionDate,
PostCode,
PropertyType,
NewBuild,
FreeholdOrLeasehold,
FlatNo,
HouseNo,
Street,
Locality,
City,
District
from first_column)

{{ silver_select_cte('CleanedTable') }}