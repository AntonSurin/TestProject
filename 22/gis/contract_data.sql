create table gis.contract_data
(
    id                           integer default nextval('gis.contract_data_id_seq'::regclass) not null
        constraint pk_contract_data
            primary key,
    contract_guid                uuid                                                          not null,
    number                       varchar(255)                                                  not null,
    date_create                  timestamp(3)                                                  not null,
    date_begin                   timestamp(3)                                                  not null,
    date_end                     timestamp(3),
    version_guid                 uuid,
    contract_object_version_guid uuid                                                          not null,
    house_id                     integer                                                       not null
);

alter table gis.contract_data
    owner to postgres;

