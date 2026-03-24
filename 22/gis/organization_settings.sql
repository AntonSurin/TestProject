create table gis.organization_settings
(
    id                     integer default nextval('gis.organization_settings_id_seq'::regclass) not null
        constraint pk_organization_settings
            primary key,
    organization_id        integer                                                               not null,
    role                   integer                                                               not null,
    gis_organization_id    integer,
    certificate_thumbprint varchar(50),
    is_kp                  boolean default false                                                 not null,
    is_operator_signature  boolean default false                                                 not null,
    is_special_kp          boolean default true                                                  not null
);

alter table gis.organization_settings
    owner to postgres;

