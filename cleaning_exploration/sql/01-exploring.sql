/*
------------------------------------------------------------
EXPLORING DATA QUALITY IN RAW EOD_OCCURENCES TABLE
------------------------------------------------------------
*/

-- Testing if the columns we selected are null
-- Count if only the null in each columns
-- Output with the count of null
SELECT 
  COUNTIF( `order` IS NULL) AS `order`, 
  COUNTIF( genus IS NULL) AS  genus,
  COUNTIF( species IS NULL) AS  species,
  COUNTIF( verbatimScientificName IS NULL) AS  verbatimScientificName, 
  COUNTIF( countryCode IS NULL) AS countryCode,
  COUNTIF( locality IS NULL) AS locality,
  COUNTIF( stateProvince IS NULL)  AS stateProvince,
  COUNTIF( individualCount IS NULL)   AS individualCount,
  COUNTIF( decimalLatitude IS NULL) AS  decimalLatitude, 
  COUNTIF( decimalLongitude IS NULL) AS decimalLongitude,
  COUNTIF( eventDate IS NULL) AS eventDate,
  COUNTIF( day IS NULL) AS day,
  COUNTIF( month IS NULL) AS month,
  COUNTIF( year IS NULL) AS year,
  COUNTIF( catalogNumber IS NULL) AS catalogNumber, 
  COUNTIF( recordedBy IS NULL) AS recordedBy,

FROM `project_id.raw_data.eod_occurences`;

-- With this we can see that species, locality and stateProvince have null values
-- Verifying which species field are null : 
SELECT DISTINCT
  genus, 
  species, 
  verbatimScientificName 
FROM `project_id.raw_data.eod_occurences`
WHERE species IS NULL 
;
-- Null species are : "Anarhynchus atrifrons","Daptrius megalopterus", they don't have species different from there genus 
SELECT 
  genus, 
  species, 
  verbatimScientificName
FROM `project_id.raw_data.eod_occurences`
WHERE verbatimScientificName in ("Anarhynchus atrifrons","Daptrius megalopterus","Daptrius chimachima","Anarhynchus mongolus") 
;

-- Verifying null locations
SELECT DISTINCT
countryCode, stateProvince
FROM `project_id.raw_data.eod_occurences`
WHERE locality IS NULL 
;

-- Verifying if species always equal to scientificName 
SELECT DISTINCT
  COUNT(*),
  COUNTIF(TRIM(LOWER(verbatimScientificName)) = TRIM(LOWER(species))) AS matching_rows,
  COUNTIF(TRIM(LOWER(verbatimScientificName)) <> TRIM(LOWER(species))) AS differing_rows
FROM `project_id.raw_data.eod_occurences`;