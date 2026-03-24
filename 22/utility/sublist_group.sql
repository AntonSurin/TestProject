create table utility.sublist_group
(
    id   integer default nextval('utility.sublist_group_id_seq'::regclass) not null
        constraint pk_sublist_group
            primary key
        constraint fk_sublist_group_sublist_group
            references utility.sublist_group,
    name varchar(255)                                                      not null
);

alter table utility.sublist_group
    owner to postgres;

