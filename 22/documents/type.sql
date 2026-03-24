create table documents.type
(
    id   integer default nextval('documents.type_id_seq'::regclass) not null
        constraint pk_type_1
            primary key,
    name varchar(100)                                               not null
);

alter table documents.type
    owner to postgres;

