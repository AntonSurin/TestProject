create sequence documents.supply_contract_sublist_id_seq;

alter sequence documents.supply_contract_sublist_id_seq owner to postgres;

alter sequence documents.supply_contract_sublist_id_seq owned by documents.supply_contract_sublist.id;

