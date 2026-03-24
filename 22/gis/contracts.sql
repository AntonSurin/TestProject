create materialized view gis.contracts as
SELECT dc.id,
       hc.house_id,
       hi.fias_house_guid,
       dc.contract_guid           AS guid,
       1                          AS doc_type,
       'Договор управления'::text AS type_name,
       dc.date_begin,
       dc.date_end,
       gb.description,
       dc.contract_status         AS status,
       hi.short_adress,
       dc.number,
       dc.date_create
FROM documents.contract dc
         JOIN gis.book gb ON gb.id = dc.contract_base_id
         LEFT JOIN documents.contracts_houses hc ON hc.contract_id = dc.id
         LEFT JOIN gis.address_info hi ON hi.house_id = hc.house_id
UNION
SELECT dc.id,
       hc.house_id,
       hi.fias_house_guid,
       dc.guid,
       0                       AS doc_type,
       'Устав'::text           AS type_name,
       dc.date_begin,
       dc.date_end,
       dc.reason               AS description,
       dc.status,
       hi.short_adress,
       NULL::character varying AS number,
       dc.date_begin           AS date_create
FROM documents.charter dc
         LEFT JOIN documents.charters_houses hc ON hc.charter_id = dc.id
         LEFT JOIN gis.address_info hi ON hi.house_id = hc.house_id
UNION
SELECT dc.id,
       hc.house_id,
       hi.fias_house_guid,
       dc.guid,
       2            AS doc_type,
       'ДРСО'::text AS type_name,
       dc.date_begin,
       dc.date_end,
       ''::text     AS description,
       dc.status,
       hi.short_adress,
       dc.number,
       dc.date_create
FROM documents.supply_contract dc
         LEFT JOIN documents.supply_contract_houses hc ON hc.contract_id = dc.id
         LEFT JOIN gis.address_info hi ON hi.house_id = hc.house_id;

alter materialized view gis.contracts owner to postgres;

