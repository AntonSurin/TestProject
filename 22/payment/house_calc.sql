create materialized view payment.house_calc as
SELECT pl.month_id,
       pl.year,
       sum(COALESCE(pb.current_calculate, 0::numeric) + COALESCE(pb.recalculate, 0::numeric)) AS calc,
       pb.house_id,
       pb.sublist_id
FROM payment.balance pb
         JOIN period.list pl ON pb.period_id = pl.id
GROUP BY pl.month_id, pl.year, pb.house_id, pb.sublist_id
HAVING sum(COALESCE(pb.current_calculate, 0::numeric) + COALESCE(pb.recalculate, 0::numeric)) <> 0::numeric;

alter materialized view payment.house_calc owner to postgres;

