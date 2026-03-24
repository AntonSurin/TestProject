create sequence documents.attachment_contract_id_seq;

alter sequence documents.attachment_contract_id_seq owner to postgres;

alter sequence documents.attachment_contract_id_seq owned by documents.attachment_contract.id;

