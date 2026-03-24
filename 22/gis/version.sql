create table gis.version
(
    id      integer default nextval('gis.version_id_seq'::regclass) not null
        constraint pk_gis_version
            primary key,
    service text,
    method  text,
    version text
);

alter table gis.version
    owner to postgres;

