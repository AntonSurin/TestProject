create table house.characteristic
(
    house_id                   integer        not null
        constraint pk_house_characteristic
            primary key,
    status_id                  smallint,
    time_zone_id               smallint,
    house_type                 smallint,
    house_management_type      smallint,
    fias_house_guid            uuid,
    unique_number              varchar(50),
    year_begin                 smallint,
    year_of_construction       smallint,
    floor_count_min            smallint,
    floor_count_max            smallint,
    floor_underground_count    smallint       not null,
    is_culture                 boolean        not null,
    document_type              smallint,
    cadastral_number           varchar(40),
    oktmo                      varchar(15),
    is_upload                  boolean        not null,
    modification_date          timestamp(3)   not null,
    area                       numeric(18, 2) not null,
    living_area                numeric(18, 2),
    non_residential_area       numeric(18, 2),
    common_propery_water       numeric(18, 2),
    common_propery_el          numeric(18, 2),
    living_count_flat          smallint,
    non_residential_count_flat smallint,
    used_special_cap_repair    boolean default false,
    is_export                  boolean default true,
    is_k_pin_epd               boolean,
    fias                       uuid,
    overhaul_protocol_gis      uuid
);

alter table house.characteristic
    owner to postgres;

create index characteristic_ix_status_id
    on house.characteristic (status_id);

create index characteristic_ix_time_zone_id
    on house.characteristic (time_zone_id);

create index characteristic_non_clustered_index_20250606_133413
    on house.characteristic (is_export);

