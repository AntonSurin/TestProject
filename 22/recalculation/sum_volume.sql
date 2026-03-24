create table recalculation.sum_volume
(
    root_id    integer not null,
    house_id   integer not null,
    flat_id    integer not null,
    account_id integer not null,
    period_id  integer not null,
    date_begin date    not null,
    date_end   date    not null,
    sumxv      numeric(15, 5),
    sumgv      numeric(15, 5),
    sumot      numeric(15, 5),
    sumel      numeric(15, 5),
    sumelday   numeric(15, 5),
    sumelnight numeric(15, 5),
    sumgkal    numeric(15, 5),
    sumgazpod  numeric(15, 5),
    sumeljl    numeric(15, 5),
    sumeldayjl numeric(15, 5),
    constraint pk_re_calculation_sum_volume
        primary key (root_id, account_id, period_id, date_begin)
);

alter table recalculation.sum_volume
    owner to postgres;

