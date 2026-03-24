create table utility.sublist_group_a_detail
(
    id             integer default nextval('utility.sublist_group_a_detail_id_seq'::regclass) not null
        constraint pk_sublist_group_a_detail
            primary key,
    group_id       integer                                                                    not null
        constraint fk_sublist_group_a_detail_sublist_group
            references utility.sublist_group,
    house_id       integer                                                                    not null
        constraint fk_sublist_group_a_detail_house
            references adress.house,
    account_id     integer                                                                    not null
        constraint fk_sublist_group_a_detail_account
            references adress.account,
    avg_type       boolean                                                                    not null,
    get_value_type boolean                                                                    not null,
    period_id      integer
);

alter table utility.sublist_group_a_detail
    owner to postgres;

create index sublist_group_a_detail_idx_group_all
    on utility.sublist_group_a_detail (account_id, group_id, house_id, period_id) include (get_value_type, avg_type);

