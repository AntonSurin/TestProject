create table documents.storage
(
    id           integer default nextval('documents.storage_id_seq'::regclass) not null
        constraint pk_storage
            primary key,
    storage_type integer                                                       not null,
    options      text                                                          not null,
    is_deleted   boolean                                                       not null
);

alter table documents.storage
    owner to postgres;

