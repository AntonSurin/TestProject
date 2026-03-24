create table gis.sublist
(
    id                      integer default nextval('gis.sublist_id_seq'::regclass) not null
        constraint pk_sub_list_3
            primary key,
    sublist_id              integer                                                 not null
        constraint fk_sub_list_sub_list1
            references utility.sublist
            on delete cascade,
    gis_code                varchar(20),
    gis_guid                uuid,
    resourse_code           varchar(20),
    resourse_guid           uuid,
    group_code              varchar(20),
    group_guid              uuid,
    gis_type                smallint                                                not null,
    organization_setting_id integer
);

alter table gis.sublist
    owner to postgres;

