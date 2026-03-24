create table gis.outage_service_code
(
    id        integer default nextval('gis.outage_service_code_id_seq'::regclass) not null
        constraint pk_outage_service_code
            primary key,
    outage_id integer                                                             not null
        constraint fk_outage_service_code_outage
            references gis.outage,
    code      integer                                                             not null
);

alter table gis.outage_service_code
    owner to postgres;

