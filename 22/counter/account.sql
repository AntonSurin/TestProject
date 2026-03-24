create table counter.account
(
    account_id integer not null
        constraint fk_account_counter_account
            references adress.account
            on update cascade on delete cascade,
    counter_id integer not null
        constraint fk_account_counter_list
            references counter.list
            on update cascade on delete cascade,
    constraint pk_account_3
        primary key (account_id, counter_id)
);

alter table counter.account
    owner to postgres;

create index account_ix_account_account_id
    on counter.account (account_id, counter_id);

create index account_ix_account_counter_id
    on counter.account (counter_id, account_id);

