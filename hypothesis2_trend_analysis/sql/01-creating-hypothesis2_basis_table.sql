/* ------------------------------------------------------------
CREATE TABLE : hypothesis2_basis
Purpose :
-- Create basis table for hypothesis 2 trend analysis
-- Using cleaned observation data as base
------------------------------------------------------------
*/

CREATE OR REPLACE TABLE `project_id.hypothesis2.hypothesis2_basis` AS (
  SELECT
    `order`,
    genus,
    species,
    scientificName,
    eu_redlist_category,
    -- Adding a Threatened - Not threatened category to divide and compare categories by 2 groups
    CASE 
      WHEN eu_redlist_code IN ("LC","NT") THEN "Not Threatened - LC, NT"
      WHEN eu_redlist_code IN ("VU","CR","EN") THEN "Threatened - VU, CR, EN"
      WHEN eu_redlist_code = "NE" THEN "Not classified"
    END AS threatened_category,
    date_date,
    year,
    month,
    countryCode,
    country_name, 
    locality,
    stateProvince,
    checklist_id, 
    recordedby,
    individualCount,
  FROM `project_id.cleaned_data.observation_alldata`
  ORDER BY date_date ASC
); 
