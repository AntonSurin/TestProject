create table recalculation.result
(
    root_id           integer not null
        constraint fk_result_root
            references recalculation.root
            on update cascade on delete cascade,
    period_id         integer not null,
    house_id          integer not null,
    flat_id           integer not null,
    account_id        integer not null
        constraint fk_result_account
            references adress.account
            on update cascade,
    sublist_id        integer not null
        constraint fk_result_sub_list
            references utility.sublist
            on update cascade,
    date_begin        date    not null,
    date_end          date,
    day               integer,
    calc_tarif        numeric(9, 2),
    recalc_tarif      numeric(9, 2),
    diff_tarif        numeric(9, 2),
    calc_volume       numeric(12, 6),
    recalc_volume     numeric(12, 6),
    diff_volume       numeric(12, 6),
    calc_result       numeric(9, 2),
    recalc_result     numeric(9, 2),
    diff_result       numeric(9, 2),
    account_parent_id integer,
    constraint pk_result
        primary key (root_id, period_id, house_id, flat_id, account_id, sublist_id, date_begin)
);

alter table recalculation.result
    owner to postgres;

create index result_idx_account_sublist_diff_result
    on recalculation.result (account_id, sublist_id, diff_result) include (root_id, house_id, diff_volume);

create index result_idx_period_account_sublist
    on recalculation.result (period_id, account_id, sublist_id) include (diff_volume);

