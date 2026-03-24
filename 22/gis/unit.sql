create table gis.unit
(
    id                   integer default nextval('gis.unit_id_seq'::regclass) not null
        constraint pk_unit_1
            primary key,
    name                 text                                                 not null,
    code_okei            varchar(10)                                          not null,
    code_group_gis       integer,
    group_unit_id        integer                                              not null
        constraint fk_unit_group_unit
            references gis.group_unit,
    ugo_national         varchar(100),
    ugo_international    varchar(100),
    symbol_national      varchar(100),
    symbol_international varchar(100)
);

alter table gis.unit
    owner to postgres;

