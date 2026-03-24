create sequence gis.contract_data_id_seq;

alter sequence gis.contract_data_id_seq owner to postgres;

alter sequence gis.contract_data_id_seq owned by gis.contract_data.id;

