create table eco.org_work_gis_book
(
    id                   integer default nextval('eco.org_work_gis_book_id_seq'::regclass) not null
        constraint pk_org_work_gis_book
            primary key,
    organization_work_id integer                                                           not null
        constraint fk_org_work_gis_book_organization_work
            references eco.organization_work,
    guid                 uuid                                                              not null,
    code                 varchar(50)                                                       not null,
    is_arch              boolean                                                           not null,
    name                 varchar(500)                                                      not null,
    group_guid           uuid                                                              not null,
    is_okei              boolean                                                           not null,
    parent_guid          uuid,
    required_work_guids  text                                                              not null,
    unit_code            varchar(50)                                                       not null
);

alter table eco.org_work_gis_book
    owner to postgres;

