create table temp.fine_account
(
    account_id integer not null,
    fine_id    integer
);

alter table temp.fine_account
    owner to postgres;

