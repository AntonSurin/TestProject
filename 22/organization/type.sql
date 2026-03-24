create table organization.type
(
    id         integer default nextval('organization.type_id_seq'::regclass) not null
        constraint pk_name_ownership
            primary key,
    short_name varchar(100)                                                  not null,
    name       varchar(200)                                                  not null
);

alter table organization.type
    owner to postgres;

