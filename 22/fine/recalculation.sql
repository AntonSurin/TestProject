create table fine.recalculation
(
    root_id           integer                  not null
        constraint fk_re_calculation_root
            references recalculation.root
            on update cascade,
    account_id        integer                  not null
        constraint fk_re_calculation_account
            references adress.account
            on update cascade,
    period_id         integer                  not null,
    date_begin        date                     not null,
    date_end          date                     not null,
    ref_rate          numeric(4, 2)            not null,
    sum_for_fine31    numeric(10, 2) default 0 not null,
    sum_for_fine60    numeric(10, 2) default 0 not null,
    sum_for_fine91    numeric(10, 2) default 0 not null,
    rate31            numeric(9, 8)            not null,
    rate60            numeric(9, 8)            not null,
    rate91            numeric(9, 8)            not null,
    count_day         integer                  not null,
    account_parent_id integer                  not null,
    fine              numeric generated always as (round(
            (((((sum_for_fine31 * rate31) / (100)::numeric) + ((sum_for_fine91 * rate91) / (100)::numeric)) +
              ((sum_for_fine60 * rate60) / (100)::numeric)) * (count_day)::numeric), 2)) stored,
    constraint pk_fine_re_calculation
        primary key (root_id, account_id, period_id, date_begin)
);

alter table fine.recalculation
    owner to postgres;

create index re_calculation_idx_period_id_root_id
    on fine.recalculation (period_id) include (root_id, account_id, date_begin);

