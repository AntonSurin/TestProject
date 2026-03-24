create table utility.sublist_group_h_detail
(
    id             integer default nextval('utility.sublist_group_h_detail_id_seq'::regclass) not null
        constraint pk_sublist_group_h_detail
            primary key,
    group_id       integer                                                                    not null
        constraint fk_sublist_group_h_detail_sublist_group
            references utility.sublist_group,
    house_id       integer                                                                    not null
        constraint fk_sublist_group_h_detail_house
            references adress.house,
    avg_type       boolean                                                                    not null,
    get_value_type boolean                                                                    not null
);

alter table utility.sublist_group_h_detail
    owner to postgres;

create index sublist_group_h_detail_idx_group_id_house_id
    on utility.sublist_group_h_detail (group_id, house_id) include (avg_type, get_value_type);

create index sublist_group_h_detail_idx_house_id_avg_type
    on utility.sublist_group_h_detail (house_id, avg_type) include (group_id);

