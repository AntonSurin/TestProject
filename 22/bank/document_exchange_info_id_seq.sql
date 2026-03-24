create sequence bank.document_exchange_info_id_seq;

alter sequence bank.document_exchange_info_id_seq owner to postgres;

alter sequence bank.document_exchange_info_id_seq owned by bank.document_exchange_info.id;

