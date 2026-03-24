create table input.list
(
    id         integer default nextval('input.list_id_seq'::regclass) not null
        constraint pk_list_10
            primary key,
    house_id   integer,
    sublist_id integer,
    name       varchar(50)
);

alter table input.list
    owner to postgres;

