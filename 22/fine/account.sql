create table fine.account
(
    account_id integer not null
        constraint pk__account__349da5862558429a
            primary key
        constraint fk_account_account1
            references adress.account
            on delete cascade,
    fine_id    integer
);

alter table fine.account
    owner to postgres;

