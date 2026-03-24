create sequence payment.document_history_detail_id_seq;

alter sequence payment.document_history_detail_id_seq owner to postgres;

alter sequence payment.document_history_detail_id_seq owned by payment.document_history_detail.id;

