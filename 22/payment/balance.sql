create table payment.balance
(
    id                integer       default nextval('payment.balance_id_seq'::regclass) not null
        constraint pk__balance
            primary key,
    house_id          integer                                                           not null,
    flat_id           integer                                                           not null,
    account_id        integer                                                           not null,
    period_id         integer                                                           not null,
    sublist_id        integer                                                           not null,
    tarif             numeric(9, 2) default 0.0                                         not null,
    normativ          numeric(9, 5),
    volume            numeric(11, 5),
    in_balance        numeric(9, 2) default 0.0                                         not null,
    current_calculate numeric(9, 2) default 0.0                                         not null,
    recalculate       numeric(9, 2) default 0.0                                         not null,
    rate_normativ     numeric(9, 2),
    pay               numeric(9, 2) default 0.0                                         not null,
    account_parent_id integer                                                           not null,
    print             integer generated always as (
        CASE
            WHEN ((COALESCE(current_calculate, (0)::numeric) <> 0.0) OR (COALESCE(recalculate, (0)::numeric) <> 0.0))
                THEN 1
            ELSE 0
            END) stored
);

alter table payment.balance
    owner to postgres;

create index balance_idx_account_parent_id
    on payment.balance (account_parent_id) include (in_balance, current_calculate, recalculate, pay);

create index balance_idx_account_parent_id_period_id
    on payment.balance (period_id, account_parent_id) include (sublist_id, tarif, volume, in_balance, current_calculate, recalculate, pay);

create index balance_idx_account_period
    on payment.balance (account_id, period_id) include (current_calculate, recalculate, pay, in_balance, house_id, sublist_id, normativ, volume, rate_normativ, account_parent_id, tarif, flat_id);

create index balance_idx_house_id
    on payment.balance (house_id, period_id) include (sublist_id, tarif, volume, in_balance, current_calculate, recalculate, pay, normativ, rate_normativ, account_id);

