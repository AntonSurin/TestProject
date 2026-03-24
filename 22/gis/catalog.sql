create table gis.catalog
(
    num          integer      not null
        constraint pk_gis_catalog
            primary key,
    modified     timestamp(3) not null,
    name         text,
    update_date  timestamp(3),
    is_presented boolean,
    is_common    boolean
);

alter table gis.catalog
    owner to postgres;

