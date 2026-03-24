create table law.file
(
    id        integer default nextval('law.file_id_seq'::regclass) not null
        constraint pk_file
            primary key,
    entity_id integer                                              not null,
    type_id   integer                                              not null,
    file_guid uuid                                                 not null,
    file_name varchar(50)                                          not null
);

alter table law.file
    owner to postgres;

