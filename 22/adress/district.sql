create table adress.district
(
    id                  integer default nextval('adress.district_id_seq'::regclass) not null
        constraint pk_district
            primary key,
    region_id           integer                                                     not null
        constraint fk_district_region
            references adress.region
            on update cascade,
    territory_id        integer                                                     not null
        constraint fk_district_territory
            references adress.territory,
    name                varchar(255)                                                not null,
    address_parser_guid uuid
);

alter table adress.district
    owner to postgres;

create index district_ix_district_region_id
    on adress.district (region_id);

