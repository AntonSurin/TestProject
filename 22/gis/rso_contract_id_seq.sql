create sequence gis.rso_contract_id_seq;

alter sequence gis.rso_contract_id_seq owner to postgres;

alter sequence gis.rso_contract_id_seq owned by gis.rso_contract.id;

