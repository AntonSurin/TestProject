create table parametr.type
(
    id          integer default nextval('parametr.type_id_seq'::regclass) not null
        constraint pk_type
            primary key,
    name        varchar(100)                                              not null,
    system_type varchar(50)
);

alter table parametr.type
    owner to postgres;

