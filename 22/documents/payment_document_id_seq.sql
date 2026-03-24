create sequence documents.payment_document_id_seq;

alter sequence documents.payment_document_id_seq owner to postgres;

alter sequence documents.payment_document_id_seq owned by documents.payment_document.id;

