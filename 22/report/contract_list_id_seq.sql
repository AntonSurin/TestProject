create sequence report.contract_list_id_seq;

alter sequence report.contract_list_id_seq owner to postgres;

alter sequence report.contract_list_id_seq owned by report.contract_list.id;

