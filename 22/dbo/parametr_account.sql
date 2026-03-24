create table dbo.parametr_account
(
    account_name   varchar(9),
    parametr_ellis varchar(10),
    parametr_name  varchar(10),
    value          varchar(255),
    string_value   varchar(255),
    date_begin     date
);

alter table dbo.parametr_account
    owner to postgres;

create index parametr_account_idx_parametr_account
    on dbo.parametr_account (account_name, parametr_name) include (value);

