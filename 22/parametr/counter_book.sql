create materialized view parametr.counter_book as
SELECT pb.number,
       pb.name
FROM parametr.book pb
         JOIN parametr.list pl ON pb.parametr_id = pl.id
         JOIN parametr.catalog pd ON pd.id = 5 AND lower(pl.short_name::text) = 'prch'::text AND pd.id = pl.catalog_id;

alter materialized view parametr.counter_book owner to postgres;

