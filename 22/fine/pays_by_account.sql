create materialized view fine.pays_by_account as
SELECT pd.account_id,
       pl.date,
       sum(pd.sum)   AS payment_sum,
       pl.period_id,
       pl.account_id AS account_parent_id
FROM payment.list pl
         JOIN payment.detal pd ON pd.account_parent_id = pl.account_id AND pl.id = pd.payment_id
WHERE pl.type_id = 0
GROUP BY pl.date, pl.period_id, pl.account_id, pd.account_id;

alter materialized view fine.pays_by_account owner to postgres;

