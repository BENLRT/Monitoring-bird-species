/* 
------------------------------------------------------------
CREATE TABLE : observation
Purpose :
-- Create a cleaned observation table with selected columns and cleaned data from raw_data.eod_occurences
------------------------------------------------------------
*/

CREATE OR REPLACE TABLE `project_id.cleaned_data.observation` AS (
  SELECT 
  `order`, 
   genus,
   -- IF species is null replace by the scientific name
   IFNULL(species,scientificName) AS species,
   verbatimScientificName AS scientificName, 
   countryCode,
   -- IF locality is null replace by "Unknown"
   IFNULL(locality,"Unknown") AS locality,
   stateProvince,
   -- IF individualCount is null, replace by 1 as one row is one species observation
   -- Change type of individualCount as integer
   CAST(IFNULL(individualCount, '1') AS INT64) AS individualCount,
   -- Change type of decimalLatitude as float and rename it Latitude
   CAST(decimalLatitude AS float64) AS Latitude, 
    -- Change type of decimalLongitude as float and rename it Longitude
   CAST(decimalLongitude AS float64) AS Longitude,
   -- Change type of eventDate as date and rename it date_date
   CAST(eventDate AS date) AS date_date,
   -- Change type of day as an integer
   CAST(day AS int64) AS day,
   -- Change type of month as an integer
   CAST(month AS int64) AS month,
   -- change type of year as an integer
   CAST(year AS int64) AS year,
   catalogNumber, 
   recordedBy,
 FROM `project_id.raw_data.eod_occurences` 

); 

/* 
------------------------------------------------------------
CREATE TABLE : join_redlist_observation
Purpose :
-- Join tables : red_list and observation 
-- See cleaning_uicn_list request to see how to remove "Not found values"
------------------------------------------------------------
*/


 CREATE OR REPLACE TABLE project_id.cleaned_data.join_redlist_observation AS (
  -- join the tables on the scientificName
  WITH join_table AS (
    SELECT 
      o.*, 
      rl.uicn_status
    FROM `project_id.cleaned_data.observation` AS o
    LEFT JOIN `project_id.raw_data.world_red_list` AS rl 
    ON o.scientificName = rl.scientificName
  )
SELECT 
    `order`, 
   genus,
   species,
   scientificName, 
  -- Put not found if scientificName is not matching with the red list
  IFNULL(uicn_status,"Not found") AS euRegionalRedListCategory,
   countryCode,
   locality,
   stateProvince,
   individualCount,
   Latitude, 
   Longitude,
   date_date,
   day,
   month,
   year,
   catalogNumber, 
   recordedBy, 

   FROM join_table
 );


-- VERIFYING THAT NO NULL IS PRESENT
SELECT 
  COUNTIF( `order` IS NULL) AS `order`, 
  COUNTIF( genus IS NULL) AS  genus,
  COUNTIF( species IS NULL) AS  species,
  COUNTIF( ScientificName IS NULL) AS  ScientificName, 
  COUNTIF( countryCode IS NULL) AS countryCode,
  COUNTIF( locality IS NULL) AS locality,
  COUNTIF( stateProvince IS NULL)  AS stateProvince,
  COUNTIF( individualCount IS NULL)   AS individualCount,
  COUNTIF( Latitude IS NULL) AS  Latitude, 
  COUNTIF( Longitude IS NULL) AS Longitude,
  COUNTIF( date_date IS NULL) AS eventDate,
  COUNTIF( day IS NULL) AS day,
  COUNTIF( month IS NULL) AS month,
  COUNTIF( year IS NULL) AS year,
  COUNTIF( catalogNumber IS NULL) AS catalogNumber, 
  COUNTIF( recordedBy IS NULL) AS recordedBy,
  COUNTIF( euRegionalRedListCategory IS NULL) AS euRegionalRedListCategory

FROM `project_id.cleaned_data.join_redlist_observation`
;