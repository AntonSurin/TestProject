create table parametr.list
(
    id                integer default nextval('parametr.list_id_seq'::regclass) not null
        constraint pk_list
            primary key,
    parent_id         integer,
    type_id           integer                                                   not null
        constraint fk_list_type
            references parametr.type
            on update cascade,
    catalog_id        integer                                                   not null
        constraint fk_list_directory
            references parametr.catalog
            on update cascade,
    is_required       boolean default false                                     not null,
    is_characteristic boolean default false                                     not null,
    short_name        varchar(15)                                               not null,
    name              varchar(200),
    len               smallint,
    precision         smallint,
    is_calculation    boolean default false                                     not null,
    is_summary        boolean default false                                     not null,
    is_reset          boolean default false                                     not null,
    default_value     varchar(200),
    description       varchar(200),
    is_export         boolean default false                                     not null,
    is_archived       boolean default false                                     not null
);

alter table parametr.list
    owner to postgres;

create unique index list_idx_parametr_list_short_name
    on parametr.list (short_name) include (type_id, catalog_id, name);

create index list_ix_list_catalog_id
    on parametr.list (is_characteristic, catalog_id) include (type_id, name, len, precision);

create index list_ix_list_type_id
    on parametr.list (type_id) include (short_name, catalog_id);

