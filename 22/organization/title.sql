create table organization.title
(
    id            integer default nextval('organization.title_id_seq'::regclass) not null
        constraint pk_title
            primary key,
    name          varchar(100)                                                   not null,
    genitive_name varchar(100)
);

alter table organization.title
    owner to postgres;

