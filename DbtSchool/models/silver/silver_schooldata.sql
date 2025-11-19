WITH Cleaned_SchoolData As(
    SELECT
    cast(EstablishmentNumber AS FLOAT) AS EstablishmentNumber,
    cast(EstablishmentName AS STRING) AS SchoolName,
    cast(LA__name_ AS STRING) AS LAName,
    cast(Easting AS FLOAT) AS Easting,
    cast(Northing AS FLOAT) AS Northing,
    cast(TypeOfEstablishment__name_ AS STRING) AS EstablishmentType,
    cast(EstablishmentTypeGroup__name_ AS STRING) AS MaintainedByAuthority,
    cast(EstablishmentStatus__name_ AS STRING) AS EstablishmentStatus,
    cast(CloseDate AS DATE) AS CloseDate,
    cast(PhaseOfEducation__name_ AS STRING) AS PhaseOfEducation,
    cast(Boarders__name_ AS STRING) AS Boarders,
    cast(NurseryProvision__name_ AS STRING) AS NurseryProvision,
    cast(Gender__name_ AS STRING) AS Gender,
    cast(SchoolCapacity AS INTEGER) AS SchoolCapacity,
    cast(SpecialClasses__name_ AS STRING) AS SpecialClasses,
    cast(NumberOfPupils AS INTEGER) AS NumberOfPupils,
    cast(NumberOfBoys AS INTEGER) AS NumberOfBoys,
    cast(NumberOfGirls AS INTEGER) AS NumberOfGirls,
    cast(Street AS STRING) AS Street,
    cast(Locality AS STRING) AS Locality,
    cast(Town AS STRING) AS Town,
    cast(Postcode AS STRING) AS PostCode
    FROM {{ref('bronze_schooldata')}}
    WHERE Postcode IS NOT NULL AND CloseDate IS NULL AND Easting IS NOT NULL AND Northing IS NOT NULL AND EstablishmentNumber IS NOT NULL),

first_column AS(
    SELECT *,
    row_number() OVER (ORDER BY PostCode) AS RowNo
    FROM Cleaned_SchoolData ),

CleanedTable AS (SELECT
RowNo,
EstablishmentNumber,
SchoolName,
LAName,
Easting,
Northing,
EstablishmentType,
MaintainedByAuthority,
EstablishmentStatus,
CloseDate,
PhaseOfEducation,
Boarders,
NurseryProvision,
Gender,
SchoolCapacity,
SpecialClasses,
NumberOfPupils,
NumberOfBoys,
NumberOfGirls,
Street,
Locality,
Town,
PostCode
from first_column)

{{ silver_select_cte('CleanedTable') }}








