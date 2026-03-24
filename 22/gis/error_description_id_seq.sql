create sequence gis.error_description_id_seq;

alter sequence gis.error_description_id_seq owner to postgres;

alter sequence gis.error_description_id_seq owned by gis.error_description.id;

