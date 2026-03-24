create table connection.list
(
    id       integer default nextval('connection.list_id_seq'::regclass) not null
        constraint pk_connection_list
            primary key,
    type_id  integer                                                     not null
        constraint fk_connection_type
            references connection.type
            on delete cascade,
    url      varchar(200)                                                not null,
    login    varchar(200)                                                not null,
    password varchar(200)                                                not null
);

alter table connection.list
    owner to postgres;

