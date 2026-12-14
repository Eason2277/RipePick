-- 每 100g 可食部分的营养参考值。nutrition 中只放来源记录实际提供的字段；
-- calories 用 kcal，vitamin_c 用 mg，fiber 和 sugar 用 g。
-- 来源 ID、官方记录 ID 和英文描述用于追溯具体品种或食用形态。
ALTER TABLE public.fruits
    ADD COLUMN nutrition JSONB,
    ADD COLUMN nutrition_source_id INTEGER REFERENCES public.source(id),
    ADD COLUMN nutrition_source_record_id TEXT,
    ADD COLUMN nutrition_source_description TEXT,
    ADD CONSTRAINT fruits_nutrition_provenance CHECK (
        (nutrition IS NULL AND nutrition_source_id IS NULL
            AND nutrition_source_record_id IS NULL AND nutrition_source_description IS NULL)
        OR
        (nutrition IS NOT NULL AND jsonb_typeof(nutrition) = 'object'
            AND nutrition_source_id IS NOT NULL
            AND nutrition_source_record_id IS NOT NULL AND nutrition_source_description IS NOT NULL)
    );
