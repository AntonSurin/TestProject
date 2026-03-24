create table dbo.counters_hist
(
    account_name varchar(9),
    flow         numeric(11, 5),
    period       varchar(4),
    flow_type    integer,
    counter_id   integer
);

alter table dbo.counters_hist
    owner to postgres;

