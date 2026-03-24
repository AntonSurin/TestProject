create table gis.count_objects
(
    id                      integer default nextval('gis.count_objects_id_seq'::regclass) not null
        constraint pk_count_objects
            primary key,
    house_id                integer                                                       not null,
    period_id               integer                                                       not null,
    count_accounts          integer default 0                                             not null,
    count_payment_documents integer default 0                                             not null
);

alter table gis.count_objects
    owner to postgres;

