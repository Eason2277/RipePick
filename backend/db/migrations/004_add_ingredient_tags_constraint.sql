-- Tag vocabulary is fixed so seeds cannot drift (fried vs deep_fried).
-- Tags are internal judgment only, never shown to users as warnings
-- (owner, 2026-12-24: no lecturing, no guilt).
ALTER TABLE public.ingredients
    ADD CONSTRAINT ingredients_tags_valid CHECK (
        tags <@ ARRAY['fried', 'high_salt', 'portable', 'strong_smell',
                      'hot', 'cold', 'sweet', 'whole_grain']
    );
