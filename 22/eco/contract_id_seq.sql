create sequence eco.contract_id_seq;

alter sequence eco.contract_id_seq owner to postgres;

alter sequence eco.contract_id_seq owned by eco.contract.id;

