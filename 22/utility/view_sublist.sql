create materialized view utility.view_sublist as
SELECT us.id,
       us.name,
       uu.name AS unit_name,
       uu.code AS okei
FROM utility.sublist us
         JOIN utility.unit uu ON uu.id = us.unit_id;

alter materialized view utility.view_sublist owner to postgres;

