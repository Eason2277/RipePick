-- 在public schema 下创建"水果早餐搭配"表，保存文件本身不会建表

create table public.fruit_pairings
(
    -- 每条搭配自己的编号，由PostgreSQL自动生成，也是本表主键
    id           INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    -- 必须指向fruits表里真实存在的水果
    fruit_id     INTEGER     NOT NULL REFERENCES public.fruits (id),

    --用来区分早餐等用餐场景；VARCHAR(30)闲置长度为30个字符
    meal_type    VARCHAR(30) NOT NULL,

    -- 具体搭配，以及向用户展示等简短理由
    pairing      TEXT        NOT NULL,
    rationale    TEXT        NOT NULL,


    -- 必须只想source表里真实存在的一条来源
    source_id    INTEGER     NOT NULL REFERENCES public.source (id),

    -- 人工记录：这份来源究竟支持上述理由中的哪一部分
    source_basis TEXT        NOT NULL
);




