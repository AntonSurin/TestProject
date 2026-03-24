create table calculation.account_sublist
(
    id                integer default nextval('calculation.account_sublist_id_seq'::regclass) not null
        constraint pk_account_sublist_1
            primary key,
    account_id        integer                                                                 not null
        constraint fk_account_sublist_account
            references adress.account
            on delete cascade,
    house_id          integer                                                                 not null,
    account_parent_id integer                                                                 not null,
    sublist_id        integer                                                                 not null,
    value             boolean                                                                 not null,
    date              date                                                                    not null
);

alter table calculation.account_sublist
    owner to postgres;

create index account_sublist_idx_account_parent_id
    on calculation.account_sublist (account_parent_id) include (account_id, sublist_id, value, date);

create index account_sublist_idx_account_value
    on calculation.account_sublist (account_id, value) include (sublist_id);

create index account_sublist_idx_value
    on calculation.account_sublist (value) include (account_id, house_id, account_parent_id, sublist_id);

