/*
------------------------------------------------------------
CREATE TABLE : observation_basis
Purpose :
-- ADD eu_redlist_category, country_name, checklist_id to cleaned observation data
-- This table will be used as basis for further analysis
------------------------------------------------------------
*/

CREATE OR REPLACE TABLE `project_id.cleaned_data.observation_basis` AS (
  SELECT 
  `order`,
    genus,
    species,
    scientificName, 
    -- Rename euRegionalRedListCategory as eu_redlist_code
    euRegionalRedListCategory AS eu_redlist_code,
    -- Add the matching category with the category_code
    CASE euRegionalRedListCategory
      WHEN 'CR' THEN 'Critically Endangered'
      WHEN 'EN' THEN 'Endangered'
      WHEN 'LC' THEN 'Least Concern'
      WHEN 'NE' THEN 'Not Evaluated'
      WHEN 'NT' THEN 'Near Threatened'
      WHEN 'VU' THEN 'Vulnerable'
    END AS eu_redlist_category,
    -- Create a checklist_id with the observer id, the date, the Latitude and Longitude
    CONCAT(
      recordedBy, "_",
      CAST(date_date AS STRING), "_",
      CAST(Latitude AS STRING), "_",
      CAST(Longitude AS STRING)
    ) AS checklist_id, 
    countryCode,
    -- Add country_name with the matching countryCode
    CASE countryCode
    WHEN 'AD' THEN 'Andorra'
    WHEN 'AL' THEN 'Albania'
    WHEN 'AT' THEN 'Austria'
    WHEN 'AX' THEN 'Aland Islands'
    WHEN 'AZ' THEN 'Azerbaijan'
    WHEN 'BA' THEN 'Bosnia and Herzegovia'
    WHEN 'BE' THEN 'Belgium'
    WHEN 'BG' THEN 'Bulgaria'
    WHEN 'BY' THEN 'Belarus'
    WHEN 'CH' THEN 'Switzerland'
    WHEN 'CZ' THEN 'Czechia'
    WHEN 'DE' THEN 'Germany'
    WHEN 'DK' THEN 'Denmark'
    WHEN 'EE' THEN 'Estonia'
    WHEN 'ES' THEN 'Spain'
    WHEN 'FI' THEN 'Finland'
    WHEN 'FO' THEN 'Faroe Islands'
    WHEN 'FR' THEN 'France'
    WHEN 'GB' THEN 'United Kingdom'
    WHEN 'GE' THEN 'Georgia'
    WHEN 'GG' THEN 'Guernsey'
    WHEN 'GI' THEN 'Gibraltar'
    WHEN 'GR' THEN 'Greece'
    WHEN 'HR' THEN 'Croatia'
    WHEN 'HU' THEN 'Hungary'
    WHEN 'IE' THEN 'Ireland'
    WHEN 'IM' THEN 'Isle of Man'
    WHEN 'IS' THEN 'Iceland'
    WHEN 'IT' THEN 'Italy'
    WHEN 'JE' THEN 'Jersey'
    WHEN 'KZ' THEN 'Kazakhstan'
    WHEN 'LI' THEN 'Liechtenstein'
    WHEN 'LT' THEN 'Lithuania'
    WHEN 'LU' THEN 'Luxembourg'
    WHEN 'LV' THEN 'Latvia'
    WHEN 'MC' THEN 'Monaco'
    WHEN 'MD' THEN 'Moldava'
    WHEN 'ME' THEN 'Montenegro'
    WHEN 'MK' THEN 'North Macedonia'
    WHEN 'MT' THEN 'Malta'
    WHEN 'NL' THEN 'Netherlands'
    WHEN 'NO' THEN 'Norway'
    WHEN 'PL' THEN 'Poland'
    WHEN 'PT' THEN 'Portugal'
    WHEN 'RO' THEN 'Romania'
    WHEN 'RS' THEN 'Serbia'
    WHEN 'RU' THEN 'Russia'
    WHEN 'SE' THEN 'Sweden'
    WHEN 'SI' THEN 'Slovenia'
    WHEN 'SJ' THEN 'Svalbard and Jan Mayen'
    WHEN 'SK' THEN 'Slovakia'
    WHEN 'SM' THEN 'San Marino'
    WHEN 'TR' THEN 'Türkiye'
    WHEN 'UA' THEN 'Ukraine'
    WHEN 'VA' THEN 'Vatican City'
    WHEN 'XK' THEN 'Kosovo'
    WHEN 'ZZ' THEN 'Unknown'
    ELSE 'Unknown'
    END AS country_name, 
    locality,
    stateProvince,
    Latitude,
    Longitude, 
    date_date,
    day,
    month,
    year,
    recordedBy,
    catalogNumber,
    individualCount
  FROM project_id.cleaned_data.join_redlist_observation 
  ORDER BY date_date ASC
); 