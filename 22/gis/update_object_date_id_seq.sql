create sequence gis.update_object_date_id_seq;

alter sequence gis.update_object_date_id_seq owner to postgres;

alter sequence gis.update_object_date_id_seq owned by gis.update_object_date.id;

