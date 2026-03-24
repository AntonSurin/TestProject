create sequence gis.sublist_id_seq;

alter sequence gis.sublist_id_seq owner to postgres;

alter sequence gis.sublist_id_seq owned by gis.sublist.id;

