-- Checking which species are missing on table world_red_list
WITH checking_not_endangered AS (
  select DISTINCT scientificName 
  from `project_id.cleaned_data.join_redlist_observation`
  WHERE  euRegionalRedListCategory = "Not endangered"
)
SELECT 
  jrlo. scientificName, 
  wrl.scientificName,
  wrl.uicn_status
FROM `project_id.raw_data.world_red_list` as wrl
RIGHT JOIN checking_not_endangered as jrlo
USING(scientificName)
; 

-- Adding the species to the world list 
INSERT INTO `project_id.raw_data.world_red_list` (scientificName, uicn_status)
VALUES
('Psittacula cyanocephala', 'LC'),
('Corvus cornix', 'LC'),
('Anarhynchus mongolus', 'NE'),
('Dendrocoptes medius', 'LC'),
('Oressochen jubatus', 'LC'),
('Daptrius megalopterus', 'LC'),
('Phalaropus tricolor', 'LC'),
('Menelikornis leucotis', 'NE'),
('Acanthis cabaret', 'LC'),
('Leucophaeus modestus', 'NE'),
('Ichthyaetus melanocephalus', 'LC'),
('Oenanthe melanoleuca', 'LC'),
('Remiz macronyx', 'NE'),
('Spizelloides arborea', 'LC'),
('Butorides virescens', 'LC'),
('Chroicocephalus philadelphia', 'LC'),
('Anser cygnoides', 'LC'),
('Ficedula speculigera', 'NE'),
('Daptrius chimachima', 'LC'),
('Psittacula eupatria', 'NE'),
('Aidemosyne modesta', 'NE'),
('Ichthyaetus ichthyaetus', 'LC'),
('Porphyrio poliocephalus', 'NE'),
('Thalasseus albididorsalis', 'NE'),
('Chroicocephalus cirrocephalus', 'LC'),
('Anarhynchus atrifrons', 'LC'),
('Thectocercus acuticaudatus', 'LC'),
('Porphyrio madagascariensis', 'LC'),
('Fringilla moreletti', 'NE'),
('Leucophaeus pipixcan', 'LC'),
('Saxicola maurus', 'LC'),
('Saxicola stejnegeri', 'LC'),
('Himantopus mexicanus', 'LC'),
('Oressochen melanopterus', 'NE'),
('Psittacula krameri', 'LC'),
('Ichthyaetus audouinii', 'EN'),
('Stercorarius maccormicki', 'LC'),
('Curruca iberiae', 'LC'),
('Anser serrirostris', 'LC'),
('Anarhynchus asiaticus', 'NT'),
('Porphyrio martinica', 'LC'),
('Chroicocephalus ridibundus', 'LC'),
('Saxicola rubicola', 'LC'),
('Stercorarius skua', 'LC'),
('Anarhynchus veredus', 'LC'),
('Anarhynchus alexandrinus', 'LC'),
('Puffinus baroli', 'NE'),
('Anarhynchus leschenaultii', 'NE'),
('Psittacula finschii', 'LC'),
('Acanthis hornemanni', 'LC'),
('Leucophaeus atricilla', 'LC'),
('Fringilla spodiogenys', 'NE'),
('Chroicocephalus genei', 'LC'),
('Antigone canadensis', 'LC');

-- Re-running the join to check if all species are now found in cleaning_eod_dataset.sql
