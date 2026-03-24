create materialized view adress.owners as
SELECT ai.house_id,
       ai.short_name_adress,
       ai.flat_name,
       ai.flat_book_id,
       ai.account_name,
       ai.old_account_name,
       ai.account_id,
       (SELECT string_agg(TRIM(BOTH FROM cl.full_name), ', '::text) AS string_agg
        FROM contragent.list cl
                 JOIN contragent.account ca ON ca.contragent_id = cl.id
                 JOIN contragent.owner_documents od ON ca.id = od.contragent_account_id
        WHERE ca.account_id = ai.account_id
          AND ca.is_responsible = true
          AND od.date_end IS NULL) AS fio,
       ai.flat_id,
       pa.value::integer           AS is_closed
FROM adress.info ai
         JOIN parametr.account pa ON pa.account_id = ai.account_id
WHERE pa.parametr_id = 1362
  AND pa.date_end IS NULL
  AND ai.account_parent_id IS NULL;

alter materialized view adress.owners owner to postgres;

