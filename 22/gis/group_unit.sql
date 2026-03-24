create table gis.group_unit
(
    id       integer default nextval('gis.group_unit_id_seq'::regclass) not null
        constraint pk_group_unit
            primary key,
    name     text                                                       not null,
    code_gis integer
);

alter table gis.group_unit
    owner to postgres;

