create materialized view payment.balance_group as
SELECT count(*)                AS count_big,
       account_id,
       account_parent_id,
       house_id,
       period_id,
       sum(in_balance)         AS in_balance,
       sum(current_calculate)  AS current_calc,
       sum(recalculate)        AS recalc,
       sum(pay)                AS pay,
       sum(COALESCE(in_balance, 0.0) + COALESCE(current_calculate, 0.0) + COALESCE(recalculate, 0.0) -
           COALESCE(pay, 0.0)) AS out_balance
FROM payment.balance pb
GROUP BY account_id, account_parent_id, period_id, house_id;

alter materialized view payment.balance_group owner to postgres;

create unique index clx_account_period
    on payment.balance_group (account_id asc, period_id desc);

create index idx_period_id
    on payment.balance_group (period_id desc) include (in_balance, current_calc, recalc, pay, account_id);

