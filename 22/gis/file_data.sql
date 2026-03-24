create table gis.file_data
(
    id         integer default nextval('gis.file_data_id_seq'::regclass) not null
        constraint pk_file_data
            primary key,
    name       varchar(100)                                              not null,
    guid       uuid,
    hash       varchar(100),
    path       varchar(100)                                              not null,
    type       integer                                                   not null,
    error_text varchar(100)
);

alter table gis.file_data
    owner to postgres;

