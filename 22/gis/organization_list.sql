create table gis.organization_list
(
    id              integer default nextval('gis.organization_list_id_seq'::regclass) not null
        constraint pk_organization_list
            primary key,
    organization_id uuid                                                              not null,
    org_ppa_guid    uuid,
    name            varchar(255)                                                      not null,
    address         varchar(255),
    is_active       boolean                                                           not null
);

alter table gis.organization_list
    owner to postgres;

