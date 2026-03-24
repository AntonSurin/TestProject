create table fine.list
(
    id         integer default nextval('fine.list_id_seq'::regclass) not null
        constraint pk_fine_names_fine
            primary key,
    name       varchar(150),
    is_default boolean default false,
    cast_id    varchar generated always as (convert((200)::character varying, id)) stored
);

alter table fine.list
    owner to postgres;

