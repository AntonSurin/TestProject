create table security.role
(
    id   integer default nextval('security.role_id_seq'::regclass) not null
        constraint pk_role
            primary key,
    name varchar(50)                                               not null
);

alter table security.role
    owner to postgres;

