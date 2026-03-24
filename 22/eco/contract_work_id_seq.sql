create sequence eco.contract_work_id_seq;

alter sequence eco.contract_work_id_seq owner to postgres;

alter sequence eco.contract_work_id_seq owned by eco.contract_work.id;

