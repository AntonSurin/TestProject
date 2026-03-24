create materialized view gis.house_characteristic as
SELECT hi.settlement_name,
       hi.short_adress,
       hc.unique_number,
       hc.fias_house_guid,
       hc.cadastral_number,
       hc.oktmo,
       hc.year_of_construction,
       hc.year_begin,
       hc.floor_count_max,
       hc.floor_underground_count,
       hc.living_count_flat,
       hc.non_residential_count_flat,
       hc.area,
       hc.living_area,
       hc.non_residential_area,
       hc.common_propery_water,
       hc.common_propery_el,
       hl.lift,
       ha.podezd
FROM house.characteristic hc
         JOIN house.info hi ON hi.house_id = hc.house_id
         LEFT JOIN (SELECT hll.house_id,
                           count(hll.house_id) AS lift
                    FROM house.lift hll
                    GROUP BY hll.house_id) hl ON hl.house_id = hc.house_id
         LEFT JOIN (SELECT haa.house_id,
                           count(haa.house_id) AS podezd
                    FROM house.access haa
                    GROUP BY haa.house_id) ha ON ha.house_id = hc.house_id
WHERE hc.is_export = true;

comment on materialized view gis.house_characteristic is '	Макарцев А. / Юркин Е.
	16.09.2021
	Представление характеристик дома для ГИС';

alter materialized view gis.house_characteristic owner to postgres;

