create table calculation.account
(
    account_id integer not null
        constraint fk_account_account
            references adress.account,
    session_id integer not null,
    constraint pk_account
        primary key (account_id, session_id)
);

alter table calculation.account
    owner to postgres;

create index account_ix_account_account_id
    on calculation.account (account_id);

