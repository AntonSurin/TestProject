create table recalculation.account
(
    account_id integer not null
        constraint fk_account_account2
            references adress.account
            on update cascade,
    session_id integer not null,
    constraint pk_account_2
        primary key (account_id, session_id)
);

alter table recalculation.account
    owner to postgres;

create index account_ix_account_account_id
    on recalculation.account (account_id);

