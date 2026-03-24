create materialized view gis.address_info as
SELECT hi.house_id,
       hc.house_type,
       hi.settlement_name,
       hi.short_adress,
       hc.fias_house_guid,
       hc.unique_number,
       hc.is_upload,
       hc.modification_date,
       hc.is_export,
       r.error_text,
       hi.order_id
FROM house.info hi
         LEFT JOIN house.characteristic hc ON hi.house_id = hc.house_id
         LEFT JOIN LATERAL ( SELECT ge.error_text
                             FROM gis.entity_queue ge
                             WHERE ge.entity_id = hi.house_id
                               AND lower(ge.type_name::text) = 'house'::text
                               AND ge.message_id = ((SELECT max(ge2.message_id) AS max
                                                     FROM gis.entity_queue ge2
                                                     WHERE lower(ge2.type_name::text) = 'house'::text
                                                       AND ge2.entity_id = hi.house_id))) r ON true;

alter materialized view gis.address_info owner to postgres;

