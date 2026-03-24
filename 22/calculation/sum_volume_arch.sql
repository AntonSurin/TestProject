create table calculation.sum_volume_arch
(
    house_id   integer not null,
    flat_id    integer not null,
    account_id integer not null,
    period_id  integer not null,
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
    constraint pk_sum_volume_arch
        primary key (account_id, period_id)
);

alter table calculation.sum_volume_arch
    owner to postgres;

