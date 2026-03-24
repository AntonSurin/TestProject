create table gis.flat_ogf_data
(
    id         integer default nextval('gis.flat_ogf_data_id_seq'::regclass) not null
        constraint pk_flat_ogf_data
            primary key,
    flat_id    integer                                                       not null,
    code_name  varchar(20)                                                   not null,
    value      varchar(50)                                                   not null,
    type_value varchar(50)                                                   not null
);

alter table gis.flat_ogf_data
    owner to postgres;

