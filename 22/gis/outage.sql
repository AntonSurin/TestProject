create table gis.outage
(
    id                 integer default nextval('gis.outage_id_seq'::regclass) not null
        constraint pk_outage
            primary key,
    status             integer                                                not null,
    object_type        integer                                                not null,
    start_date         timestamp(3)                                           not null,
    end_date           timestamp(3),
    outage_gis_guid    uuid,
    cancelled_date     timestamp(3),
    published_date     timestamp(3),
    outage_kind_guid   uuid                                                   not null,
    outage_type        integer                                                not null,
    outage_reason_guid uuid                                                   not null,
    outage_reason_text varchar(1000),
    additional_info    varchar(1000),
    cancelled_reason   varchar(1000),
    is_edit            boolean                                                not null,
    is_from_gis        boolean                                                not null
);

alter table gis.outage
    owner to postgres;

