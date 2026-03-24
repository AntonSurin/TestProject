create table report.sublist_group
(
    id         integer default nextval('report.sublist_group_id_seq'::regclass) not null
        constraint pk_sub_list_group_1
            primary key,
    guid       uuid                                                             not null,
    sublist_id integer                                                          not null,
    group_id   integer
);

alter table report.sublist_group
    owner to postgres;

