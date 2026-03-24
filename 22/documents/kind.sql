create table documents.kind
(
    id            integer default nextval('documents.kind_id_seq'::regclass) not null
        constraint pk_vid
            primary key,
    type_id       integer                                                    not null
        constraint fk_vid_type
            references documents.type,
    name          varchar(250)                                               not null,
    genitive_name varchar(250)
);

alter table documents.kind
    owner to postgres;

