create table gis.volume_quality_common
(
    id                  integer default nextval('gis.volume_quality_common_id_seq'::regclass) not null
        constraint pk_volume_quality_common
            primary key,
    contract_type       integer                                                               not null,
    contract_guid       uuid                                                                  not null,
    period_id           integer                                                               not null
        constraint fk_volume_quality_common_list
            references period.list,
    status_gis          integer                                                               not null,
    reason_of_annulment varchar(1000),
    date_update_gis     timestamp(3),
    is_edit_arcus       boolean
);

alter table gis.volume_quality_common
    owner to postgres;

