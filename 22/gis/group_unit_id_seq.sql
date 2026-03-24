create sequence gis.group_unit_id_seq;

alter sequence gis.group_unit_id_seq owner to postgres;

alter sequence gis.group_unit_id_seq owned by gis.group_unit.id;

