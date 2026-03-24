create table counter."group"
(
    id            integer default nextval('counter.group_id_seq'::regclass) not null
        constraint pk_group
            primary key,
    name          varchar(200)                                              not null,
    sublist_id    integer
        constraint fk_group_sub_list
            references utility.sublist,
    sublist_id_by varchar(100)
);

alter table counter."group"
    owner to postgres;

