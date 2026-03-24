create sequence domyland.payment_documents_id_seq;

alter sequence domyland.payment_documents_id_seq owner to postgres;

alter sequence domyland.payment_documents_id_seq owned by domyland.payment_documents.id;

