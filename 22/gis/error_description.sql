create table gis.error_description
(
    id          integer default nextval('gis.error_description_id_seq'::regclass) not null
        constraint pk_gis_error_description
            primary key,
    error_code  varchar(11)                                                       not null,
    description text,
    solve       text
);

alter table gis.error_description
    owner to postgres;

