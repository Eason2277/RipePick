-- Breakfast ingredient vocabulary (owner direction 2026-12-24):
-- common breakfasts across China with data support, common foreign
-- breakfasts with smaller coverage. One row per tappable item.
-- All rows start at data_tier B: no nutrition data recorded yet.
-- A row is promoted to A only when nutrition + provenance are filled.
-- Tags are internal only, never shown to users as warnings.
INSERT INTO public.ingredients (name, roles, tags, cuisine, data_tier) VALUES
    -- Chinese
    ('油条',     ARRAY['staple'],            ARRAY['fried'],               'cn', 'B'),
    ('鸡蛋饼',   ARRAY['staple','protein'],  ARRAY[]::TEXT[],              'cn', 'B'),
    ('包子',     ARRAY['staple','protein'],  ARRAY['hot','portable'],      'cn', 'B'),
    ('馒头',     ARRAY['staple'],            ARRAY['hot'],                 'cn', 'B'),
    ('花卷',     ARRAY['staple'],            ARRAY['hot'],                 'cn', 'B'),
    ('白粥',     ARRAY['staple','drink'],    ARRAY['hot'],                 'cn', 'B'),
    ('小米粥',   ARRAY['staple','drink'],    ARRAY['hot','whole_grain'],   'cn', 'B'),
    ('豆浆',     ARRAY['drink','protein'],   ARRAY['hot'],                 'cn', 'B'),
    ('豆腐脑',   ARRAY['protein'],           ARRAY['hot'],                 'cn', 'B'),
    ('咸鸭蛋',   ARRAY['protein'],           ARRAY['high_salt'],           'cn', 'B'),
    ('茶叶蛋',   ARRAY['protein'],           ARRAY['portable'],            'cn', 'B'),
    ('水煮蛋',   ARRAY['protein'],           ARRAY['portable'],            'cn', 'B'),
    ('煎饼果子', ARRAY['staple','protein'],  ARRAY['portable'],            'cn', 'B'),
    ('烧饼',     ARRAY['staple'],            ARRAY['portable'],            'cn', 'B'),
    ('玉米',     ARRAY['staple'],            ARRAY['whole_grain','hot'],   'cn', 'B'),
    ('红薯',     ARRAY['staple'],            ARRAY['whole_grain','sweet'], 'cn', 'B'),
    ('紫薯',     ARRAY['staple'],            ARRAY['whole_grain','sweet'], 'cn', 'B'),
    ('汤圆',     ARRAY['staple'],            ARRAY['hot','sweet'],         'cn', 'B'),
    ('馄饨',     ARRAY['staple','protein'],  ARRAY['hot'],                 'cn', 'B'),
    ('肉夹馍',   ARRAY['staple','protein'],  ARRAY['portable'],            'cn', 'B'),
    ('糍粑',     ARRAY['staple'],            ARRAY['sweet'],               'cn', 'B'),
    ('年糕',     ARRAY['staple'],            ARRAY['sweet'],               'cn', 'B'),
    -- Western
    ('全麦吐司', ARRAY['staple'],            ARRAY['whole_grain'],         'western', 'B'),
    ('白吐司',   ARRAY['staple'],            ARRAY[]::TEXT[],              'western', 'B'),
    ('可颂',     ARRAY['staple'],            ARRAY['sweet'],               'western', 'B'),
    ('燕麦',     ARRAY['staple'],            ARRAY['whole_grain','hot'],   'western', 'B'),
    ('麦片',     ARRAY['staple'],            ARRAY['sweet'],               'western', 'B'),
    ('牛奶',     ARRAY['drink','protein'],   ARRAY[]::TEXT[],              'western', 'B'),
    ('希腊酸奶', ARRAY['protein'],           ARRAY['cold'],                'western', 'B'),
    ('酸奶',     ARRAY['protein'],           ARRAY['cold','sweet'],        'western', 'B'),
    ('奶酪片',   ARRAY['protein'],           ARRAY['high_salt'],           'western', 'B'),
    ('培根',     ARRAY['protein'],           ARRAY['high_salt','fried'],  'western', 'B'),
    ('火腿片',   ARRAY['protein'],           ARRAY['high_salt'],           'western', 'B'),
    ('煎蛋',     ARRAY['protein'],           ARRAY['fried'],               'western', 'B'),
    ('炒蛋',     ARRAY['protein'],           ARRAY['hot'],                 'western', 'B'),
    ('花生酱',   ARRAY['side'],              ARRAY[]::TEXT[],              'western', 'B'),
    ('果酱',     ARRAY['side'],              ARRAY['sweet'],               'western', 'B'),
    ('咖啡',     ARRAY['drink'],             ARRAY['hot'],                 'western', 'B'),
    ('橙汁',     ARRAY['drink'],             ARRAY['cold','sweet'],        'western', 'B'),
    ('香肠',     ARRAY['protein'],           ARRAY['high_salt'],           'western', 'B'),
    -- Japanese
    ('米饭',     ARRAY['staple'],            ARRAY['hot'],                 'japanese', 'B'),
    ('味噌汤',   ARRAY['drink','protein'],   ARRAY['hot','high_salt'],     'japanese', 'B'),
    ('纳豆',     ARRAY['protein'],           ARRAY['strong_smell'],        'japanese', 'B'),
    ('玉子烧',   ARRAY['protein'],           ARRAY['sweet'],               'japanese', 'B'),
    ('烤鱼',     ARRAY['protein'],           ARRAY['hot','strong_smell'],  'japanese', 'B'),
    ('饭团',     ARRAY['staple','protein'],  ARRAY['portable','cold'],     'japanese', 'B'),
    ('豆腐',     ARRAY['protein'],           ARRAY['cold'],                'japanese', 'B'),
    ('海苔',     ARRAY['side'],              ARRAY[]::TEXT[],              'japanese', 'B'),
    ('绿茶',     ARRAY['drink'],             ARRAY['hot'],                 'japanese', 'B'),
    ('乌冬面',   ARRAY['staple'],            ARRAY['hot'],                 'japanese', 'B'),
    ('荞麦面',   ARRAY['staple'],            ARRAY[]::TEXT[],              'japanese', 'B'),
    -- Vegetable sides (pairing support only)
    ('番茄',     ARRAY['side'],              ARRAY[]::TEXT[],              'common', 'B'),
    ('黄瓜',     ARRAY['side'],              ARRAY['cold'],                'common', 'B'),
    ('生菜',     ARRAY['side'],              ARRAY['cold'],                'common', 'B')
ON CONFLICT (name) DO NOTHING;
