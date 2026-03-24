create table dbo.pay
(
    account_name varchar(9),
    pay          numeric(9, 2),
    fine         numeric(9, 2),
    data_pay     date,
    date_batch   date,
    number_batch integer,
    bank         integer,
    bank_name    varchar(255),
    batch_id     integer,
    payment_id   integer,
    sum_batch    numeric(9, 2)
);

alter table dbo.pay
    owner to postgres;

