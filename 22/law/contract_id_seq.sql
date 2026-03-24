create sequence law.contract_id_seq;

alter sequence law.contract_id_seq owner to postgres;

alter sequence law.contract_id_seq owned by law.contract.id;

