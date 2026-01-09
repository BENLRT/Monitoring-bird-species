/* 
------------------------------------------------------------
CREATE TABLE : year_trend_by_status_analysis
Purpose : 
- Build a complete yearly trend dataset (2010–2023)
- Enrich observations with GAM trend modeling outputs
- Prepare data for BI & Looker dashboards
------------------------------------------------------------
*/

CREATE OR REPLACE TABLE `project_id.hypothesis2.year_trend_by_status_analysis` AS (
  --  For missing date values, add a complete yearly calendar
  WITH calendar AS (
    -- Create calendar of years, and year_date 
    SELECT 
      year, 
      -- Convert the year to a date (January 1st of each year)  
      DATE(year,1,1) AS year_date
    -- Generate an array of years from 2010 to 2023
    -- Convert array to rows
    FROM UNNEST(GENERATE_ARRAY(2010, 2023)) AS year   
  ),
  -- Combinations of species and their redlist and threatened categories
  distinct_cat AS (
    SELECT DISTINCT
      `order`,
      genus,
      species,
      scientificName,
      eu_redlist_category,
      threatened_category,
      countryCode,
      country_name,
      stateProvince
    FROM `project_id.hypothesis2.species_yearly_trends`
  ), 
  -- Create complete matrix: each species-category for each year (2010-2023)
  join_cat_year AS (
    SELECT *
    FROM distinct_cat
    CROSS JOIN calendar
  ),
  -- Left join with observation data to fill in counts, using NULL for missing years
  -- selecting relevant columns from species_yearly_trends table
  ---- order, genus, species, scientificName, eu_redlist_category, threatened_category, year, countryCode, country_name, stateProvince, total_individuals, count_per_checklist
  join_data_catyear AS (
    SELECT
      cy.order,
      cy.genus,
      cy.species,
      cy.scientificName,
      cy.eu_redlist_category,
      cy.threatened_category,
      cy.year,
      cy.year_date,
      cy.countryCode,
      cy.country_name,
      cy.stateProvince,
      yt.total_individuals,
      yt.count_per_checklist
    FROM join_cat_year AS cy
    LEFT JOIN `project_id.hypothesis2.species_yearly_trends` AS yt
    USING(`order`, genus, species, scientificName,eu_redlist_category, threatened_category, year, countryCode, country_name, stateProvince)
  ),
  -- Extract GAM model results: observed mean and smoothed trend values by species and year
  -- From species_trend_points table
  -- This table was created in ../python/03-hypothesis2_GAM_Kendall_with_statisticalTest.ipynb
  tr_points AS (
    SELECT
      `order`, 
      genus, 
      species, 
      scientificName,
      eu_redlist_category, 
      threatened_category,
      country_name, 
      stateProvince, 
      year,
      obs_mean, 
      trend_smooth
    FROM `project_id.hypothesis2.species_trend_points`
  ),
  -- Join data with trend model results and use LAG window function to get previous year values for trend comparison
  with_lag AS (
    SELECT
      `order`,
      genus,
      species,
      scientificName,
      eu_redlist_category,
      threatened_category,
      year,
      year_date,
      countryCode,
      country_name,
      stateProvince,
      total_individuals,
      count_per_checklist,
      -- Last year count per checklist value with LAG function
      LAG(count_per_checklist) OVER(PARTITION BY `order`, genus, species, scientificName,eu_redlist_category, threatened_category, countryCode, country_name, stateProvince ORDER BY year) AS count_last_year,
      -- mean observed value from GAM model
      obs_mean,
      -- trend smoothed value from GAM model
      trend_smooth,
      -- trend smoothed last year value with LAG function
      LAG(trend_smooth) OVER(PARTITION BY `order`, genus, species, scientificName,eu_redlist_category, threatened_category,countryCode, country_name, stateProvince ORDER BY year) AS trend_smooth_last_year
    FROM join_data_catyear AS jdc
    LEFT JOIN tr_points AS tp
    USING (
      `order`, 
      genus, 
      species, 
      scientificName,
      eu_redlist_category, 
      threatened_category,
      country_name, 
      stateProvince, 
      year
    )
  ) -- final WITH statement
  -- Final SELECT to format the table
  SELECT
   `order`,
    genus,
    species,
    scientificName,
    eu_redlist_category,
    CASE eu_redlist_category
    -- Creating a sorting column for redlist categories
      WHEN "Critically Endangered" THEN 1
      WHEN "Endangered" THEN 2
      WHEN "Vulnerable" THEN 3
      WHEN "Near Threatened" THEN 4
      WHEN "Least Concern" THEN 5
      WHEN "Not Evaluated" THEN 6
      ELSE 99
    END AS sort_redlist,
    threatened_category,
    year,
    year_date,
    countryCode,
    country_name,
    stateProvince,
    total_individuals,
    -- Data with 0 for years with no observations
    IFNULL(ROUND(count_per_checklist,0),0) AS count_per_checklist,
    IFNULL(ROUND(count_last_year,0),0) AS count_last_year,
    IFNULL(ROUND(count_per_checklist - count_last_year,0),0) AS diff_last_year,
    IFNULL(ROUND(SAFE_DIVIDE(count_per_checklist - count_last_year, count_last_year),0),0) AS diffpct_last_year,
    -- Year-to-year trend label
    -- Decrease, Increase, Stable
    -- Using IFNULL to assign 0 difference pct for first year (no last year value)
    -- Decrease if difference pct <0
    -- Increase if difference pct >0
    -- Stable if difference pct = 0
    CASE
      WHEN IFNULL(ROUND(SAFE_DIVIDE(count_per_checklist - count_last_year, count_last_year),0),0) < 0 THEN 'Decrease'
      WHEN IFNULL(ROUND(SAFE_DIVIDE(count_per_checklist - count_last_year, count_last_year),0),0) > 0 THEN 'Increase'
      WHEN IFNULL(ROUND(SAFE_DIVIDE(count_per_checklist - count_last_year, count_last_year),0),0) = 0 THEN 'Stable'
    END AS trend_label,
    -- Count of different dimensions
    -- Total number of species
    COUNT(DISTINCT scientificName) OVER() AS total_species,
    -- Total number of countries
    COUNT(DISTINCT country_name) OVER() AS total_countries,
    -- Total number of states/provinces
    COUNT(DISTINCT stateProvince) OVER() AS total_states,
    obs_mean,
    trend_smooth,
    trend_smooth_last_year,

  FROM with_lag
)
;