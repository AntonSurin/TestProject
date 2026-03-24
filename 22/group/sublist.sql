create table "group".sublist
(
    id         integer default nextval('"group".sublist_id_seq'::regclass) not null
        constraint pk_sub_list_1
            primary key,
    group_id   integer                                                     not null
        constraint fk_sub_list_list
            references "group".list
            on delete cascade,
    sublist_id integer                                                     not null
        constraint fk_sub_list_sub_list1
            references utility.sublist
            on delete cascade,
    value      boolean
);

alter table "group".sublist
    owner to postgres;

