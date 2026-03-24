create sequence gis.count_objects_id_seq;

alter sequence gis.count_objects_id_seq owner to postgres;

alter sequence gis.count_objects_id_seq owned by gis.count_objects.id;

