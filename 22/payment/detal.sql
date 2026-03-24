create table payment.detal
(
    id                integer       default nextval('payment.detal_id_seq'::regclass) not null
        constraint pk_detal
            primary key,
    payment_id        integer                                                         not null
        constraint fk_detal_list_payment
            references payment.list
            on delete cascade,
    account_id        integer                                                         not null
        constraint fk_detal_account
            references adress.account,
    sublist_id        integer                                                         not null
        constraint fk_detal_detal_sub_util
            references utility.sublist,
    period_id         integer                                                         not null
        constraint fk_detal_list
            references period.list
            on update cascade,
    sum               numeric(9, 2) default 0.0                                       not null,
    account_parent_id integer                                                         not null,
    is_manual         boolean       default false                                     not null
);

alter table payment.detal
    owner to postgres;

create index detal_idx_account_sum
    on payment.detal (account_id, period_id, sum) include (payment_id, sublist_id);

create index detal_idx_detal_id_list_payment
    on payment.detal (payment_id, sublist_id) include (sum, period_id);

create index detal_idx_detal_payment_id
    on payment.detal (payment_id);

create index detal_idx_payment_sum
    on payment.detal (payment_id, sum) include (account_id);

create index detal_idx_period_sum
    on payment.detal (account_parent_id, period_id, sum) include (payment_id, account_id, sublist_id);

create unique index detal_idx_unique_payment_detal
    on payment.detal (payment_id, account_id, sublist_id);

