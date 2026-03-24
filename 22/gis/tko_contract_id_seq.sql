create sequence gis.tko_contract_id_seq;

alter sequence gis.tko_contract_id_seq owner to postgres;

alter sequence gis.tko_contract_id_seq owned by gis.tko_contract.id;

