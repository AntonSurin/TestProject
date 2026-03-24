create table connection.type
(
    id         integer default nextval('connection.type_id_seq'::regclass) not null
        constraint pk_connection_type
            primary key,
    short_name varchar(50)                                                 not null
);

alter table connection.type
    owner to postgres;

