create table dbo.info
(
    account_name varchar(9),
    info         varchar(1000)
);

alter table dbo.info
    owner to postgres;

