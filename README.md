# Bird Observation and Conservation Insights in Europe
This project was carried out during my 9-week Data Analytics bootcamp at Le Wagon.
It was developed in a team of four, and focuses on the use of citizen science data to support bird conservation efforts in Europe.

You can find : 
- The public presentation here: https://www.youtube.com/watch?v=u0w6fUiFpew
- The public dashboard here: https://lookerstudio.google.com/s/n-5jF0BRbyU
---
## Dataset - EOD (eBird Observation Dataset)
Source : https://www.gbif.org/dataset/4fa7b334-ce0d-4e88-aaae-2e0c138d049e

eBird is a global citizen science project led by the Cornell Lab of Ornithology, and is currently the world’s largest bird observation database. 
The dataset accounts for:
- observer effort and bias
- detection probability
- spatial and temporal variability

Researchers, educators, and conservationists worldwide use eBird data to study and protect birds
---
## Goal of the analysis
The main research question of this project is : how can citizen science data be used to monitor threatened bird species and support conservation in Europe?
To answer this question, we established 4 hypothesis :
1. The birdwatching activity shows where and what species are present in different areas.
2. Endangered bird species observations show stronger population declines over time (compared to non-threatened species). 
3. Climate Seasonality is impacting bird observation patterns with endangered species showing altered seasonal distributions. 
4. Predictive and conservation value: “Can citizen-science trends serve as early-warning indicators for species not yet in Red List decline?” 
---
## Scope of the repository
This repository will contain only my my contribution to the group project. 
My work was focused on : 
- Data cleaning and preparation
- Analysis of Hypothesis 2 (population trends of threatened vs non-threatened species)
- Use of SQL (BigQuery), Python, and Looker Studio for analysis and visualization

Please note that:
- The Red List status used in this project corresponds to the 2025 classification
- As a result, we do not analyze the historical evolution of Red List status over time, but rather compare trends based on the current classification
---
### Methods & Tools

- **SQL (BigQuery):** data extraction, aggregation, trend computation  
- **Python:** data analysis, GAM modeling, statistical testing  
- **Looker Studio:** dashboards and KPI visualization  
---
## Arborescence
```text
├── cleaning_exploration/
│   └── sql/
├── hypothesis_2_trend_analysis/
│   ├── sql/
│   └── python/
