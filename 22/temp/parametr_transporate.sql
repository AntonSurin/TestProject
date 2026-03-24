create table temp.parametr_transporate
(
    house_id     integer not null,
    flat_id      integer not null,
    account_id   integer not null,
    territory_id integer not null,
    period_id    integer not null,
    date_begin   date    not null,
    date_end     date    not null
);

alter table temp.parametr_transporate
    owner to postgres;

