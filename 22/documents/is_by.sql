create table documents.is_by
(
    id            integer default nextval('documents.is_by_id_seq'::regclass) not null
        constraint pk_is_by
            primary key,
    type_id       integer                                                     not null
        constraint fk_is_by_type
            references documents.type,
    name          varchar(255)                                                not null,
    genitive_name varchar(255)
);

alter table documents.is_by
    owner to postgres;

