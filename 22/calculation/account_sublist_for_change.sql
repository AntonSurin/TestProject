create table calculation.account_sublist_for_change
(
    id                integer default nextval('calculation.account_sublist_for_change_id_seq'::regclass) not null
        constraint pk__account_s__3214ec275f5018c1
            primary key,
    account_id        integer                                                                            not null
        constraint fk_account_sublist_for_change_account
            references adress.account
            on delete cascade,
    account_parent_id integer                                                                            not null,
    sublist_id        integer                                                                            not null,
    value             boolean                                                                            not null,
    date_begin        date                                                                               not null,
    date_end          date,
    period_id         integer
);

alter table calculation.account_sublist_for_change
    owner to postgres;

create index account_sublist_for_change_idx_period_id_acc_part_id
    on calculation.account_sublist_for_change (account_parent_id, period_id) include (account_id, sublist_id, value, date_begin, date_end);

