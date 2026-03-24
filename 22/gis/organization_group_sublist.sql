create table gis.organization_group_sublist
(
    id                      integer default nextval('gis.organization_group_sublist_id_seq'::regclass) not null
        constraint pk_organization_group_sublist
            primary key,
    organization_setting_id integer                                                                    not null
        constraint fk_organization_group_sublist_organization_settings
            references gis.organization_settings
            on delete cascade,
    group_id                integer
);

alter table gis.organization_group_sublist
    owner to postgres;

