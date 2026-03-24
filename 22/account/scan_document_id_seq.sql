create sequence account.scan_document_id_seq;

alter sequence account.scan_document_id_seq owner to postgres;

alter sequence account.scan_document_id_seq owned by account.scan_document.id;

