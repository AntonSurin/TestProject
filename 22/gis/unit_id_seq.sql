create sequence gis.unit_id_seq;

alter sequence gis.unit_id_seq owner to postgres;

alter sequence gis.unit_id_seq owned by gis.unit.id;

