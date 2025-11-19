SELECT
  pc.PostCode AS TargetPostcode,
  sch.EstablishmentNumber AS SchoolEstablishmentNumber,
  sch.SchoolName,
  sch.PostCode AS SchoolPostcode,
  SQRT(POWER(pc.Easting - sch.Easting, 2) + POWER(pc.Northing - sch.Northing, 2)) AS DistanceMeters
FROM {{ ref('silver_postcodes') }} AS pc
JOIN {{ ref('silver_schooldata') }} AS sch
  ON sch.Easting IS NOT NULL AND sch.Northing IS NOT NULL
QUALIFY ROW_NUMBER() OVER (PARTITION BY pc.PostCode ORDER BY DistanceMeters ASC) <= 5






