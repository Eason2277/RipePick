-- Snapshot of the local ripepick_dev.public schema, inspected on 2026-12-07.
-- Reference only: do not run this file against an existing database.
-- Apply changes through the versioned files in db/migrations/.

CREATE TABLE public.source (
    id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title       TEXT NOT NULL,
    publisher   TEXT,
    url         TEXT,
    accessed_at DATE
);

CREATE TABLE public.fruits (
    id                           INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name                         TEXT NOT NULL,
    nutrition                    JSONB,
    nutrition_source_id          INTEGER REFERENCES public.source(id),
    nutrition_source_record_id   TEXT,
    nutrition_source_description TEXT,
    CONSTRAINT fruits_nutrition_provenance CHECK (
        (nutrition IS NULL AND nutrition_source_id IS NULL
            AND nutrition_source_record_id IS NULL AND nutrition_source_description IS NULL)
        OR
        (nutrition IS NOT NULL AND jsonb_typeof(nutrition) = 'object'
            AND nutrition_source_id IS NOT NULL
            AND nutrition_source_record_id IS NOT NULL AND nutrition_source_description IS NOT NULL)
    )
);

CREATE TABLE public.fruit_pairings (
    id           INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    fruit_id     INTEGER NOT NULL REFERENCES public.fruits(id),
    meal_type    VARCHAR(30) NOT NULL,
    pairing      TEXT NOT NULL,
    rationale    TEXT NOT NULL,
    source_id    INTEGER NOT NULL REFERENCES public.source(id),
    source_basis TEXT NOT NULL
);
