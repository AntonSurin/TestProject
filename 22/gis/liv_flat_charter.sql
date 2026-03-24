create table gis.liv_flat_charter
(
    id                      integer default nextval('gis.liv_flat_charter_id_seq'::regclass) not null
        constraint pk_liv_flat_charter
            primary key,
    charter_id              integer                                                          not null
        constraint fk_liv_flat_charter_charter
            references gis.charter_data,
    payment_guid            uuid                                                             not null,
    begin_date              timestamp(3)                                                     not null,
    end_date                timestamp(3)                                                     not null,
    for_members_payment     numeric(10, 2),
    for_non_members_payment numeric(10, 2),
    status_gis              integer                                                          not null
);

alter table gis.liv_flat_charter
    owner to postgres;

