create table gis.organization_house
(
    id                      integer default nextval('gis.organization_house_id_seq'::regclass) not null
        constraint pk_organization_house
            primary key,
    organization_setting_id integer                                                            not null
        constraint fk_organization_house_organization_settings
            references gis.organization_settings
            on delete cascade,
    house_id                integer                                                            not null
);

alter table gis.organization_house
    owner to postgres;

