create table calculation.sum_volume
(
    account_id integer not null
        constraint pk_sum_volume
            primary key,
    flat_id    integer not null,
    house_id   integer not null,
    sumxv      numeric(15, 5),
    sumgv      numeric(15, 5),
    sumot      numeric(15, 5),
    sumel      numeric(15, 5),
    sumelday   numeric(15, 5),
    sumelnight numeric(15, 5),
    sumgkal    numeric(15, 5),
    sumgazpod  numeric(15, 5),
    sumeljl    numeric(15, 5),
    sumeldayjl numeric(15, 5)
);

alter table calculation.sum_volume
    owner to postgres;

