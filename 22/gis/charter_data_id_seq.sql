create sequence gis.charter_data_id_seq;

alter sequence gis.charter_data_id_seq owner to postgres;

alter sequence gis.charter_data_id_seq owned by gis.charter_data.id;

