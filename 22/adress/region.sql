create table adress.region
(
    id                  integer default nextval('adress.region_id_seq'::regclass) not null
        constraint pk_region
            primary key,
    name                varchar(255)                                              not null,
    code                varchar(3),
    address_parser_guid uuid
);

alter table adress.region
    owner to postgres;

