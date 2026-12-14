-- 水果目录来自 product/PRODUCT.md 附录 A 的 30 种首批候选。
-- 这里只记录名称，不据此推断营养、季节、功效或推荐适用场景。
-- 按名称跳过本地已有记录；不修改既有水果及其关联数据。
WITH seed(name) AS (
    VALUES
        ('橙子'), ('橘子'), ('柚子'), ('柠檬'), ('金桔'),
        ('草莓'), ('蓝莓'), ('葡萄'), ('桑葚'), ('樱桃'),
        ('芒果'), ('榴莲'), ('荔枝'), ('龙眼'), ('菠萝'),
        ('桃子'), ('李子'), ('杏'), ('杨梅'), ('枣'),
        ('西瓜'), ('哈密瓜'), ('甜瓜'),
        ('苹果'), ('梨'), ('山楂'), ('枇杷'),
        ('火龙果'), ('百香果'), ('猕猴桃')
)
INSERT INTO public.fruits (name)
SELECT seed.name
FROM seed
WHERE NOT EXISTS (
    SELECT 1 FROM public.fruits AS existing WHERE existing.name = seed.name
)
RETURNING id, name;
