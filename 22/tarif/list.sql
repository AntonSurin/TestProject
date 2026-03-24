create table tarif.list
(
    id           integer default nextval('tarif.list_id_seq'::regclass) not null
        constraint pk_list_5
            primary key,
    name         varchar(100),
    provider_id  integer                                                not null
        constraint fk_list_provider
            references utility.provider
            on update cascade,
    sublist_id   integer                                                not null
        constraint fk_list_sub_list
            references utility.sublist
            on update cascade,
    territory_id integer                                                not null
        constraint fk_list_territory
            references adress.territory
            on update cascade,
    value        numeric(10, 2),
    document     varchar(200),
    is_global    boolean
);

alter table tarif.list
    owner to postgres;

create index list_ix_list_sub_list_id
    on tarif.list (sublist_id) include (provider_id, value);

create index list_ix_territory_id
    on tarif.list (territory_id) include (provider_id, value, sublist_id);

