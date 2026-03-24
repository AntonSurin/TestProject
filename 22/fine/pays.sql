create materialized view fine.pays as
SELECT cl.id       AS contragent_id,
       pl.date,
       sum(pl.sum) AS detail_sum,
       pl.period_id
FROM contragent.list cl
         JOIN contragent.contract cc ON cc.contragent_id = cl.id
         JOIN contragent.contract_account ca ON ca.contract_id = cc.id
         JOIN payment.list pl ON pl.account_id = ca.account_id
WHERE pl.type_id = 0
GROUP BY cl.id, pl.date, pl.period_id;

alter materialized view fine.pays owner to postgres;

