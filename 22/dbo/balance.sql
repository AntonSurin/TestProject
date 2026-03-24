create table dbo.balance
(
    account_name varchar(9),
    code_sublist varchar(2),
    sublist_id   integer,
    in_balance   numeric(9, 2)
);

alter table dbo.balance
    owner to postgres;

