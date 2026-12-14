-- USDA FoodData Central SR Legacy (April 2018), public domain (CC0).
-- Values are per 100g edible portion. Source descriptions identify the measured variety/form.
-- Missing nutrient values are omitted, never replaced with zero or inferred.
-- A matched USDA entry is a reference value, not proof that every Chinese variety is identical.
INSERT INTO public.source (title, publisher, url, accessed_at)
SELECT 'USDA FoodData Central SR Legacy (April 2018)', 'USDA Agricultural Research Service', 'https://fdc.nal.usda.gov/fdc-datasets/FoodData_Central_sr_legacy_food_csv_2018-04.zip', CURRENT_DATE
WHERE NOT EXISTS (SELECT 1 FROM public.source WHERE url = 'https://fdc.nal.usda.gov/fdc-datasets/FoodData_Central_sr_legacy_food_csv_2018-04.zip');

WITH seed(name, record_id, description, nutrition) AS (
    VALUES
        ('橙子', '169097', 'Oranges, raw, all commercial varieties', '{"calories":47.0,"fiber":2.4,"sugar":9.35,"vitamin_c":53.2}'::jsonb),
        ('橘子', '169105', 'Tangerines, (mandarin oranges), raw', '{"calories":53.0,"fiber":1.8,"sugar":10.58,"vitamin_c":26.7}'::jsonb),
        ('柚子', '167754', 'Pummelo, raw', '{"calories":38.0,"fiber":1.0,"vitamin_c":61.0}'::jsonb),
        ('柠檬', '167746', 'Lemons, raw, without peel', '{"calories":29.0,"fiber":2.8,"sugar":2.5,"vitamin_c":53.0}'::jsonb),
        ('金桔', '168154', 'Kumquats, raw', '{"calories":71.0,"fiber":6.5,"sugar":9.36,"vitamin_c":43.9}'::jsonb),
        ('草莓', '167762', 'Strawberries, raw', '{"calories":32.0,"fiber":2.0,"sugar":4.89,"vitamin_c":58.8}'::jsonb),
        ('蓝莓', '171711', 'Blueberries, raw', '{"calories":57.0,"fiber":2.4,"sugar":9.96,"vitamin_c":9.7}'::jsonb),
        ('葡萄', '174683', 'Grapes, red or green (European type, such as Thompson seedless), raw', '{"calories":69.0,"fiber":0.9,"sugar":15.48,"vitamin_c":3.2}'::jsonb),
        ('桑葚', '169913', 'Mulberries, raw', '{"calories":43.0,"fiber":1.7,"sugar":8.1,"vitamin_c":36.4}'::jsonb),
        ('樱桃', '171719', 'Cherries, sweet, raw', '{"calories":63.0,"fiber":2.1,"sugar":12.82,"vitamin_c":7.0}'::jsonb),
        ('芒果', '169910', 'Mangos, raw', '{"calories":60.0,"fiber":1.6,"sugar":13.66,"vitamin_c":36.4}'::jsonb),
        ('荔枝', '169086', 'Litchis, raw', '{"calories":66.0,"fiber":1.3,"sugar":15.23,"vitamin_c":71.5}'::jsonb),
        ('龙眼', '169089', 'Longans, raw', '{"calories":60.0,"fiber":1.1,"vitamin_c":84.0}'::jsonb),
        ('菠萝', '169124', 'Pineapple, raw, all varieties', '{"calories":50.0,"fiber":1.4,"sugar":9.85,"vitamin_c":47.8}'::jsonb),
        ('桃子', '169928', 'Peaches, yellow, raw', '{"calories":39.0,"fiber":1.5,"sugar":8.39,"vitamin_c":6.6}'::jsonb),
        ('李子', '169949', 'Plums, raw', '{"calories":46.0,"fiber":1.4,"sugar":9.92,"vitamin_c":9.5}'::jsonb),
        ('杏', '171697', 'Apricots, raw', '{"calories":48.0,"fiber":2.0,"sugar":9.24,"vitamin_c":10.0}'::jsonb),
        ('西瓜', '167765', 'Watermelon, raw', '{"calories":30.0,"fiber":0.4,"sugar":6.2,"vitamin_c":8.1}'::jsonb),
        ('苹果', '171688', 'Apples, raw, with skin (Includes foods for USDA''s Food Distribution Program)', '{"calories":52.0,"fiber":2.4,"sugar":10.39,"vitamin_c":4.6}'::jsonb),
        ('梨', '169118', 'Pears, raw', '{"calories":57.0,"fiber":3.1,"sugar":9.75,"vitamin_c":4.3}'::jsonb),
        ('枇杷', '169908', 'Loquats, raw', '{"calories":47.0,"fiber":1.7,"vitamin_c":1.0}'::jsonb),
        ('百香果', '169108', 'Passion-fruit, (granadilla), purple, raw', '{"calories":97.0,"fiber":10.4,"sugar":11.2,"vitamin_c":30.0}'::jsonb),
        ('猕猴桃', '168153', 'Kiwifruit, green, raw', '{"calories":61.0,"fiber":3.0,"sugar":8.99,"vitamin_c":92.7}'::jsonb),
        ('香蕉', '173944', 'Bananas, raw', '{"calories":89.0,"fiber":2.6,"sugar":12.23,"vitamin_c":8.7}'::jsonb)
), source_row AS (
    SELECT id FROM public.source WHERE url = 'https://fdc.nal.usda.gov/fdc-datasets/FoodData_Central_sr_legacy_food_csv_2018-04.zip' ORDER BY id LIMIT 1
)
UPDATE public.fruits AS fruit
SET nutrition = seed.nutrition,
    nutrition_source_id = source_row.id,
    nutrition_source_record_id = seed.record_id,
    nutrition_source_description = seed.description
FROM seed CROSS JOIN source_row
WHERE fruit.name = seed.name AND fruit.nutrition IS NULL
RETURNING fruit.id, fruit.name, fruit.nutrition_source_record_id;
