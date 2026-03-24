create sequence house.contract_id_seq;

alter sequence house.contract_id_seq owner to postgres;

alter sequence house.contract_id_seq owned by house.contract.id;

