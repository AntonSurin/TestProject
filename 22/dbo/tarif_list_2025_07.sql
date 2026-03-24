create table dbo.tarif_list_2025_07
(
    name         varchar(100),
    provider_id  integer,
    sub_list_id  integer,
    territory_id integer,
    value        numeric(15, 2),
    document     varchar(500),
    is_global    boolean,
    old_tarif_id integer,
    type         varchar(50),
    insert_date  timestamp(3)
);

alter table dbo.tarif_list_2025_07
    owner to postgres;

