create materialized view adress.light_info as
SELECT af.house_id,
       aa.flat_id,
       aa.id                                                AS account_id,
       af.flat_book_id,
       ast.type_id                                          AS settlement_type_id,
       astr.street_book_id,
       astr.settlement_id,
       ah.street_id,
       asb.short_name                                       AS street_book_name,
       astr.name                                            AS street_name,
       ah.number                                            AS house_number,
       ah.inner_city_district_id,
       acd.name                                             AS inner_city_district,
       ak.short_name                                        AS house_kind_name,
       ah.korpus,
       afb.short_name                                       AS flat_book_name,
       afb.name                                             AS flat_book_full_name,
       af.name                                              AS flat_name,
       aa.name                                              AS account_name,
       aa.old_name                                          AS old_account_name,
       (ap.short_name::text || ' '::text) || ast.name::text AS settlement_name,
       ah.order_id,
       aa.order_id                                          AS account_order_id,
       aa.parent_id                                         AS account_parent_id
FROM adress.house ah
         JOIN adress.street astr ON astr.id = ah.street_id
         JOIN adress.street_book asb ON asb.id = astr.street_book_id
         JOIN adress.flat af ON af.house_id = ah.id
         JOIN adress.flat_book afb ON afb.id = af.flat_book_id
         JOIN adress.account aa ON aa.flat_id = af.id
         JOIN adress.settlement ast ON ast.id = astr.settlement_id
         JOIN adress.settlement_type ap ON ap.id = ast.type_id
         JOIN adress.house_kind ak ON ak.id = ah.house_kind_id
         JOIN adress.inner_city_district acd ON acd.id = ah.inner_city_district_id;

alter materialized view adress.light_info owner to postgres;

create unique index clx_house_light_info
    on adress.light_info (account_id);

create index idx_house_id
    on adress.light_info (house_id) include (flat_id, account_id, flat_book_id, flat_book_full_name, flat_name, account_name, account_order_id);

