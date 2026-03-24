create table dbo.re_calc
(
    account_name varchar(9),
    sublist      integer,
    sublist_id   integer,
    re_calc_sum  numeric(9, 2),
    reason_code  integer,
    reason       varchar(255)
);

alter table dbo.re_calc
    owner to postgres;

