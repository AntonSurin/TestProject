create sequence house.ogf_data_id_seq;

alter sequence house.ogf_data_id_seq owner to postgres;

alter sequence house.ogf_data_id_seq owned by house.ogf_data.id;

