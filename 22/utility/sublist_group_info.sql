create table utility.sublist_group_info
(
    id         integer default nextval('utility.sublist_group_info_id_seq'::regclass) not null
        constraint pk_sublist_group_info
            primary key,
    group_id   integer                                                                not null
        constraint fk_sublist_group_info_sublist_group
            references utility.sublist_group,
    sublist_id integer                                                                not null
        constraint fk_sublist_group_info_sub_list
            references utility.sublist
);

alter table utility.sublist_group_info
    owner to postgres;

create index sublist_group_info_idx_susblist_id_group_id
    on utility.sublist_group_info (sublist_id) include (group_id);

