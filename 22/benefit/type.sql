create table benefit.type
(
    id   integer default nextval('benefit.type_id_seq'::regclass) not null
        constraint pk_type_4
            primary key,
    name varchar(255)                                             not null
);

alter table benefit.type
    owner to postgres;

