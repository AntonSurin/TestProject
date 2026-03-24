create table gis.volume
(
    id                       integer default nextval('gis.volume_id_seq'::regclass) not null
        constraint pk_volume_1
            primary key,
    volume_quality_common_id integer                                                not null
        constraint fk_volume_volume_quality_common
            references gis.volume_quality_common,
    house_id                 integer                                                not null
        constraint fk_volume_characteristic
            references house.characteristic,
    service_code             varchar(50)                                            not null,
    service_guid             uuid                                                   not null,
    is_municipal_resource    boolean                                                not null,
    resource_code            varchar(50)                                            not null,
    resource_guid            uuid                                                   not null,
    okei_unit                varchar(50)                                            not null,
    volume                   numeric(18, 6)                                         not null,
    volume_t2                numeric(18, 6),
    volume_t3                numeric(18, 6),
    metering_device_code     varchar(50),
    metering_device_guid     uuid
);

alter table gis.volume
    owner to postgres;

