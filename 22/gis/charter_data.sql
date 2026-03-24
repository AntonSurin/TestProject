create table gis.charter_data
(
    id                           integer default nextval('gis.charter_data_id_seq'::regclass) not null
        constraint pk_charter_data
            primary key,
    charter_guid                 uuid                                                         not null,
    date_create                  timestamp(3)                                                 not null,
    date_begin                   timestamp(3)                                                 not null,
    date_end                     timestamp(3),
    version_guid                 uuid,
    contract_object_version_guid uuid                                                         not null,
    house_id                     integer                                                      not null
);

alter table gis.charter_data
    owner to postgres;

