create sequence documents.contract_sublist_id_seq;

alter sequence documents.contract_sublist_id_seq owner to postgres;

alter sequence documents.contract_sublist_id_seq owned by documents.contract_sublist.id;

