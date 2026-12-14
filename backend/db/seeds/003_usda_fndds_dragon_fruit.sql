-- USDA FoodData Central FNDDS 2021–2023, published 2024-10-31, CC0.
-- FDC 2709234 is "Dragon fruit" (additional description: pitaya).
-- Per 100g reference values; this is not a measured value for every local variety.
INSERT INTO public.source (title, publisher, url, accessed_at)
SELECT 'USDA FoodData Central FNDDS 2021–2023 (2024-10-31)',
       'USDA Agricultural Research Service',
       'https://fdc.nal.usda.gov/fdc-datasets/FoodData_Central_survey_food_json_2024-10-31.zip',
       CURRENT_DATE
WHERE NOT EXISTS (
    SELECT 1 FROM public.source
    WHERE url = 'https://fdc.nal.usda.gov/fdc-datasets/FoodData_Central_survey_food_json_2024-10-31.zip'
);

UPDATE public.fruits AS fruit
SET nutrition = '{"calories":68,"fiber":1.8,"sugar":12,"vitamin_c":19.8}'::jsonb,
    nutrition_source_id = source.id,
    nutrition_source_record_id = '2709234',
    nutrition_source_description = 'Dragon fruit'
FROM public.source AS source
WHERE fruit.name = '火龙果'
  AND fruit.nutrition IS NULL
  AND source.url = 'https://fdc.nal.usda.gov/fdc-datasets/FoodData_Central_survey_food_json_2024-10-31.zip'
RETURNING fruit.id, fruit.name, fruit.nutrition_source_record_id;
