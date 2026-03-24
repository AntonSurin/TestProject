create table "group".list
(
    id   integer default nextval('"group".list_id_seq'::regclass) not null
        constraint pk_list_4
            primary key,
    name varchar(200)
);

alter table "group".list
    owner to postgres;

