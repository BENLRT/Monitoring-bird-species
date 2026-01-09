/* 
------------------------------------------------------------
CREATE TABLE : species_yearly_trends
Purpose : 
-- Create table for species yearly trends analysis in python
-- Using checklist_redlist table as base
-- Aggregating individualCount per checklist and year
-- Creating count per checklist to normalize individualCount by number of checklists
-- This will help to compare species trends over years controlling for observation effort
-- GROUP BY species, year, location, threatened category
------------------------------------------------------------
*/



CREATE OR REPLACE TABLE `project_id.hypothesis2.species_yearly_trends` AS (
  SELECT
    `order`,
    genus,
    species,
    scientificName,
    threatened_category,
    eu_redlist_category,
    country_name,
    countryCode,
    stateProvince,
    year,
    -- count per checklist
    SUM(individualCount) / COUNT(DISTINCT checklist_id) AS count_per_checklist,
    -- total individual 
    SUM(individualCount) AS total_individuals,
    COUNT(DISTINCT checklist_id) AS n_checklists
  FROM `project_id.hypothesis2.hypothesis2_basis`
  GROUP BY `order`,genus, species,scientificName, threatened_category, eu_redlist_category, country_name, countryCode, stateProvince, year
);