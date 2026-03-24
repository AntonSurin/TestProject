create sequence payment.document_check_id_seq;

alter sequence payment.document_check_id_seq owner to postgres;

alter sequence payment.document_check_id_seq owned by payment.document_check.id;

