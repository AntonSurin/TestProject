create table gis.outage_object
(
    id        integer default nextval('gis.outage_object_id_seq'::regclass) not null
        constraint pk_outage_object
            primary key,
    outage_id integer                                                       not null
        constraint fk_outage_object_outage
            references gis.outage,
    house_id  integer                                                       not null
        constraint fk_outage_object_characteristic
            references house.characteristic,
    flat_id   integer
        constraint fk_outage_object_flat
            references house.flat
);

alter table gis.outage_object
    owner to postgres;

