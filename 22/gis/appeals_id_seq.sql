create sequence gis.appeals_id_seq;

alter sequence gis.appeals_id_seq owner to postgres;

alter sequence gis.appeals_id_seq owned by gis.appeals.id;

