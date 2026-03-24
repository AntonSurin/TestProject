create table dbo.counters
(
    account_name  varchar(9),
    sublist_id    integer,
    prev_value    numeric(12, 5),
    value         numeric(12, 5),
    serial_number varchar(50),
    ver_date      date,
    stump_number  varchar(50),
    number        integer,
    counter_id    integer
);

alter table dbo.counters
    owner to postgres;

