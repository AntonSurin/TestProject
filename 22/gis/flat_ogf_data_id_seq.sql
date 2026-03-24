create sequence gis.flat_ogf_data_id_seq;

alter sequence gis.flat_ogf_data_id_seq owner to postgres;

alter sequence gis.flat_ogf_data_id_seq owned by gis.flat_ogf_data.id;

