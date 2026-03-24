create table gis.liv_flat_service
(
    id          integer default nextval('gis.liv_flat_service_id_seq'::regclass) not null
        constraint pk_liv_flat_service
            primary key,
    contract_id integer
        constraint fk_liv_flat_service_liv_flat_contract
            references gis.liv_flat_contract,
    charter_id  integer
        constraint fk_liv_flat_service_liv_flat_charter
            references gis.liv_flat_charter,
    code        varchar(50)                                                      not null,
    guid        uuid                                                             not null,
    payment     numeric(10, 2)
);

alter table gis.liv_flat_service
    owner to postgres;

