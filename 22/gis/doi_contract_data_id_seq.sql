create sequence gis.doi_contract_data_id_seq;

alter sequence gis.doi_contract_data_id_seq owner to postgres;

alter sequence gis.doi_contract_data_id_seq owned by gis.doi_contract_data.id;

