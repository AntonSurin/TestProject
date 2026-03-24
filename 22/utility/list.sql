create table utility.list
(
    id         integer  default nextval('utility.list_id_seq'::regclass) not null
        constraint pk_list_1
            primary key,
    code       varchar(20),
    guid       uuid,
    name       varchar(100)                                              not null,
    short_name varchar(20),
    sort       smallint default 0,
    date_begin date,
    number     integer
);

alter table utility.list
    owner to postgres;

