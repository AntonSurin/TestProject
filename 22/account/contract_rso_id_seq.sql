create sequence account.contract_rso_id_seq;

alter sequence account.contract_rso_id_seq owner to postgres;

alter sequence account.contract_rso_id_seq owned by account.contract_rso.id;

