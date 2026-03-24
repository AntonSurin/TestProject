create sequence gis.file_data_id_seq;

alter sequence gis.file_data_id_seq owner to postgres;

alter sequence gis.file_data_id_seq owned by gis.file_data.id;

