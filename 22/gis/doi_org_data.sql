create table gis.doi_org_data
(
    id           integer default nextval('gis.doi_org_data_id_seq'::regclass) not null
        constraint pk_doi_org_data
            primary key,
    reg_org_guid uuid,
    inn          varchar(12),
    ogrn         varchar(15),
    full_name    varchar(500),
    short_name   varchar(150)
);

alter table gis.doi_org_data
    owner to postgres;

