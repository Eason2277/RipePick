CREATE TABLE public.ingredients
(
    id                           INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name                         TEXT   NOT NULL UNIQUE,
    name_en                      TEXT,
    roles                        TEXT[] NOT NULL,
    tags                         TEXT[] NOT NULL DEFAULT '{}',
    cuisine                      TEXT   NOT NULL,
    data_tier                    TEXT   NOT NULL,
    nutrition                    JSONB,
    nutrition_source_id          INTEGER REFERENCES public.source (id),
    nutrition_source_record_id   TEXT,
    nutrition_source_description TEXT,

    CONSTRAINT ingredients_roles_valid CHECK (
        cardinality(roles) > 0
            AND roles <@ ARRAY ['staple', 'protein', 'fruit','drink','side']
        ),

    CONSTRAINT ingredients_cuisine_valid CHECK (
        cuisine IN ('cn', 'western', 'japanese', 'common')
        ),
    CONSTRAINT ingredients_data_tier_valid CHECK (
        data_tier IN ('A', 'B')
        ),

    CONSTRAINT ingredients_nutrition_provenance CHECK (
        (nutrition IS NULL AND nutrition_source_id IS NULL AND nutrition_source_record_id IS NULL AND nutrition_source_description IS NULL)
        OR
        (nutrition IS NOT NULL AND jsonb_typeof(nutrition) = 'object' AND nutrition_source_id IS NOT NULL AND nutrition_source_record_id IS NOT NULL AND nutrition_source_description IS NOT NULL)
        )
);

INSERT INTO public.ingredients (name, roles, cuisine, data_tier, nutrition,
    nutrition_source_id, nutrition_source_record_id, nutrition_source_description)
SELECT name, ARRAY['fruit'], 'common',
       CASE WHEN nutrition IS NULL THEN 'B' ELSE 'A' END,
       nutrition, nutrition_source_id, nutrition_source_record_id,
       nutrition_source_description
FROM public.fruits;