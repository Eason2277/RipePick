# Database reference

`schema.sql` is a reference snapshot of the local `ripepick_dev.public` schema as inspected on 2026-12-07. It is not a migration and should not be run against an existing database. Schema changes belong in `migrations/`.

## Tables in the snapshot

- `public.fruits`: `id` is an automatically generated integer primary key; `name` is required text. Optional `nutrition` contains sourced reference values per 100g edible portion; source fields preserve the exact official record and food description.
- `public.source`: `id` is an automatically generated integer primary key; `title` is required text; `publisher`, `url`, and `accessed_at` are optional.
- `public.fruit_pairings`: links a fruit and a breakfast pairing to a source and states which part of the rationale that source supports.

The `fruit_seasons` statement in the DataGrip console remains a draft; that table is not in the database.

## Seed data

- `seeds/001_fruit_names.sql` adds the 30 names in `product/PRODUCT.md` Appendix A when absent. The pre-existing banana is retained, so the local catalog has 31 distinct names as of 2026-12-07.
- `seeds/002_usda_nutrition.sql` fills only currently empty nutrition fields for 24 clearly matched fruits. The source is [USDA FoodData Central SR Legacy April 2018](https://fdc.nal.usda.gov/download-datasets/), which USDA publishes under CC0. Every row preserves its FDC ID and English food description. The JSON uses `calories` (kcal), `vitamin_c` (mg), `fiber` (g), and `sugar` (g) per 100g edible portion. A missing key means the source record did not supply that value; it does not mean zero.
- `seeds/003_usda_fndds_dragon_fruit.sql` adds a sourced dragon fruit (火龙果) reference from [USDA FNDDS 2021–2023](https://fdc.nal.usda.gov/download-datasets/) record 2709234. It is a survey-food reference, not a measurement of every local variety.
- Six fruits still have no nutrition values: 哈密瓜、山楂、杨梅、枣、榴莲、甜瓜. The USDA records reviewed do not clearly match these Chinese names or usage forms, so no value was inferred.

These seed files do not supply seasonality, taste scores, selection/storage tips, or fruit-specific health claims. Such claims need separate identified sources and data fields before they can appear in recommendations. The source descriptions make variety and food-form differences visible; a reference value must not be presented as an exact measurement for every locally sold variety.
