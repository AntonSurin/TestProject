create table gis.debt_address
(
    id              integer default nextval('gis.debt_address_id_seq'::regclass) not null
        constraint pk_debt_address
            primary key,
    address         varchar(300)                                                 not null,
    address_details varchar(50),
    fias_house_guid uuid                                                         not null,
    house_id        integer,
    flat_id         integer,
    object_guid     uuid
);

alter table gis.debt_address
    owner to postgres;

