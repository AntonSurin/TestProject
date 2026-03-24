create sequence payment.document_unclosed_detail_id_seq;

alter sequence payment.document_unclosed_detail_id_seq owner to postgres;

alter sequence payment.document_unclosed_detail_id_seq owned by payment.document_unclosed_detail.id;

