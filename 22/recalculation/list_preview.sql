create table recalculation.list_preview
(
    root_id           integer not null,
    period_id         integer not null,
    house_id          integer not null,
    flat_id           integer not null,
    account_id        integer not null,
    sublist_id        integer not null,
    date_begin        date    not null,
    date_end          date,
    tarif_value       numeric(9, 5),
    volume_value      numeric(12, 6),
    account_parent_id integer,
    session_id        integer,
    day               smallint generated always as (convert("int"(), (datediff('day'::text,
                                                                               (date_begin)::timestamp without time zone,
                                                                               (date_end)::timestamp without time zone) +
                                                                      1))) stored,
    result            numeric generated always as (convert("numeric"((10)::numeric, 3),
                                                           (COALESCE(volume_value, (0)::numeric) *
                                                            COALESCE(tarif_value, (0)::numeric)))) stored
);

alter table recalculation.list_preview
    owner to postgres;

