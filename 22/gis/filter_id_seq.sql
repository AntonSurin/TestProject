create sequence gis.filter_id_seq;

alter sequence gis.filter_id_seq owner to postgres;

alter sequence gis.filter_id_seq owned by gis.filter.id;

