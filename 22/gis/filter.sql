create table gis.filter
(
    id         integer default nextval('gis.filter_id_seq'::regclass) not null
        constraint pk_filter
            primary key,
    name       varchar(50)                                            not null,
    value      varchar(500)                                           not null,
    is_default boolean                                                not null,
    type_name  varchar(50)                                            not null
);

alter table gis.filter
    owner to postgres;

